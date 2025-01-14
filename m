From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rustic: init module
Date: Tue, 14 Jan 2025 16:20:36 +0000
Message-ID: <372935.rc1915169037@nixpkgs.nixlore.dev>
In-Reply-To: <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
References: <372935@nixpkgs.nixlore.dev> <372935.patch.619f94bf5ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372935#discussion_r1915169037
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,444 @@
> [...]
> +
> +      pipeJsonIntoCmd =
> +        if o.pipeJsonInto ? nothing then
> +          ""
> +        else if o.pipeJsonInto ? command then
> +          " --json | ${o.pipeJsonInto.command} \"$1\""
> +        else if o.pipeJsonInto ? prometheus then
> +          " --json | ${prometheusWriteScript o.pipeJsonInto.prometheus.nodeExporterCollectorFolder} \"$1\""

As with PostgreSQL, in my opinion the integration with Prometheus is overly specific for this module. There are other observability clients, such as Amazon CloudWatch Agent added after 24.11; should this module know about them all?

How easy would it be for the operator to integrate this module with Prometheus themselves using the generic constructs?
