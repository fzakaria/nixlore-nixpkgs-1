From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 22:31:09 +0000
Message-ID: <373042.rc1915698423@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1915189805@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1915189805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915698423
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +
> +      pipeJsonIntoCmd =
> +        if o.pipeJsonInto ? nothing then
> +          ""
> +        else if o.pipeJsonInto ? command then
> +          " --json | ${o.pipeJsonInto.command} \"$1\""
> +        else if o.pipeJsonInto ? prometheus then
> +          " --json | ${prometheusWriteScript o.pipeJsonInto.prometheus.nodeExporterCollectorFolder} \"$1\""

AFAICT it'd be very hard: the JSON output of  rustic would only be put in `journalctl`, and parsing metrics from there would be of significant complexity.

This being said, if we do allow the `pipeJsonInto.command` variant, then the complexity is basically this:
```nix
{
  prometheusNumericMetrics = [
    "files_new"
    "files_changed"
    "files_unmodified"
    "total_files_processed"
    "total_bytes_processed"
    "dirs_new"
    "dirs_changed"
    "dirs_unmodified"
    "total_dirs_processed"
    "total_dirsize_processed"
    "data_blobs"
    "tree_blobs"
    "data_added"
    "data_added_packed"
    "data_added_files"
    "data_added_files_packed"
    "data_added_trees"
    "data_added_trees_packed"
    "backup_duration"
    "total_duration"
  ];

  prometheusTimeMetrics = [
    "backup_start"
    "backup_end"
  ];

  prometheusAllMetrics = prometheusNumericMetrics ++ prometheusTimeMetrics;

  prometheusJqTemplate = lib.concatMapStrings (m: ''
    rustic_backup_${m}{id=\"{{id}}\"} {{${m}}}
  '') prometheusAllMetrics;

  prometheusWriteScript =
    f:
    pkgs.writeScript "rustic-write-to-prometheus" ''
      #!${pkgs.bash}/bin/bash
      set -euo pipefail

      ${pkgs.jq}/bin/jq -r --arg template "${prometheusJqTemplate}" '
        . as $json
        | $template
        | gsub("{{id}}"; "'"$1"'")
        ${lib.concatMapStrings (
          m: ''| gsub("{{${m}}}"; $json.summary.${m} | tostring)''
        ) prometheusNumericMetrics}
        ${lib.concatMapStrings
          # jq's `fromdate` builtins do not support sub-second accuracy (as of early 2025)
          (
            m:
            ''| gsub("{{${m}}}"; $json.summary.${m} | sub(".[0-9]{0,9}Z"; "Z") | fromdateiso8601 | tostring)''
          )
          prometheusTimeMetrics
        }
      ' > "${f}/rustic-backup-$1.prom.next"
      mv "${f}/rustic-backup-$1.prom.next" "${f}/rustic-backup-$1.prom"
    '';

  # Then pipeJsonInto.command = prometheusWriteScript myFolder
}
```

This requires quite a bit of knowledge of rustic-specific information, and I thought it'd make sense to integrate that directly into NixOS.

I also do believe that we can  accept any further PR to add support for Amazon CloudWatch Agent or similar: just like for `postgresql` I believe that we can reuse the generic infrastructure to have the target-specific cost be relatively small, and thus we can avoid each user of such system having to re-pay the cost of implementing it by upstreaming everything into nixpkgs.
