From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/auditd: support plugins
Date: Tue, 01 Jul 2025 23:09:22 +0000
Message-ID: <420043.rc2178704988@nixpkgs.nixlore.dev>
In-Reply-To: <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
References: <420043@nixpkgs.nixlore.dev> <420043.patch.ee774bb6244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420043#discussion_r2178704988
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -4,15 +4,82 @@
> [...]
> +              If the free space in the filesystem containing log_file drops below this value, the audit daemon takes the action specified by
> +              space_left_action. If the value of space_left is specified as a whole number, it is interpreted as an absolute size in megabytes
> +              (MiB). If the value is specified as a number between 1 and 99 followed by a percentage sign (e.g., 5%), the audit daemon calculates
> +              the absolute size in megabytes based on the size of the filesystem  containing  log_file. (E.g., if the filesystem containing
> +              log_file is 2 gigabytes in size, and space_left is set to 25%, then the audit daemon sets space_left to approximately 500 megabytes.
> +              Note that this calculation is performed when the audit daemon starts, so if you resize the filesystem containing log_file while the
> +              audit daemon is running, you should send the audit daemon SIGHUP to re-read the configuration file and recalculate the correct per‐
> +              centage.

Reference options like this:

```
{option}`log_file`
```
