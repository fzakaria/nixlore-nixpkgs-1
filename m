From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Insync: bugfix of 3.8.6.50504, and upgrade to 3.8.7.50516
Date: Fri, 19 Jan 2024 18:46:20 +0000
Message-ID: <279426.rc1459542403@nixpkgs.nixlore.dev>
In-Reply-To: <279426.rc1458053341@nixpkgs.nixlore.dev>
References: <279426@nixpkgs.nixlore.dev> <279426.rc1458053341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279426#discussion_r1459542403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync/package.nix b/pkgs/by-name/in/insync/package.nix
> @@ -71,47 +81,42 @@ let
> [...]
> +        shift
> +        set -- start --no-daemon "$@"
> +    elif [ "$1" == start_daemon ]; then
> +        shift
> +        set -- start "$@"
> +    fi
> +
> +    LC_TIME=C exec /usr/lib/insync/insync "$@" &>>~/.config/Insync/out.txt

this has issues too because all the output is captured and there is no information conveyed to the user.  additionally, the out.txt file seems to get deleted when trying start the service and nothing is printed out either which makes troubleshooting impossible.

test run output
<pre>
[nix-shell:~/.cache/nixpkgs-review/pr-279426-1]$ ./results/insync/bin/insync

[nix-shell:~/.cache/nixpkgs-review/pr-279426-1]$ cat ~/.config/Insync/out.txt
Usage: insync [OPTIONS] COMMAND [ARGS]...

  Command line interface for the Insync process. Insync is an application that
  syncs all your Google Drive & OneDrive accounts to your local filesystem. It
  integrates with your file manager so you can use your Google Drive or
  OneDrive files locally while getting the benefits of the cloud. Sync any
  local folder, sync multiple accounts and sync across Linux, Windows and Mac.

Options:
  --help  Show this message and exit.

Commands:
  account            Manage accounts.
  config             Manage app settings.
  conflict           Resolve conflicts, and set automatic resolution...
  error              Manage and resolve errors and items that require...
  export-option      Manage the export option (for Google-format files).
  get-proxy          Get current proxy settings.
  hide               Hide Insync
  ignore-rules       Manage rules for an account to ignore specific files from
                     syncing.
  open-cloud         Open the selected Google or OneDrive file in the Web...
  open-share-dialog  Open the share dialog for the selected Google or...
  pause              Pause syncing (for all accounts).
  quit               Quit Insync
  resume             Resume syncing (for all accounts).
  selective-sync     Selectively sync cloud files to local via an ncurses...
  set-proxy          Set proxy settings.
  show               Show Insync
  start              Start Insync
  status             Get the overall app status, or per-file sync status.
  version            Show version

[nix-shell:~/.cache/nixpkgs-review/pr-279426-1]$ ./results/insync/bin/insync start

[nix-shell:~/.cache/nixpkgs-review/pr-279426-1]$ cat ~/.config/Insync/out.txt
cat: /home/anna/.config/Insync/out.txt: No such file or directory
</pre>
