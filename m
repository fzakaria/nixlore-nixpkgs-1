From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hcp: init at 0.8.0
Date: Thu, 02 Jan 2025 20:08:56 +0000
Message-ID: <370162.rc1901222579@nixpkgs.nixlore.dev>
In-Reply-To: <370162.rc1901001677@nixpkgs.nixlore.dev>
References: <370162@nixpkgs.nixlore.dev> <370162.rc1901001677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370162#discussion_r1901222579
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-/Nf180odZB5X3Fj4cfz0TdYEfGKtkkh4qI9eRfz+meQ=";
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +

I added the version check but I'm getting the below error. `hcp version` outputs `hcp v0.8.0 go1.23.4 amd64`. Is the "v" prefix the issue? Tried adding `glibc` to `nativeInstallCheckInputs` but that did not work.

```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
doInstallCheck = true;
versionCheckProgramArg = [ "version" ];
```

```
error: builder for '/nix/store/mkvvqzqmcn9xspbl4g5q1absgwnc0ikl-hcp-0.8.0.drv' failed with exit code 2;
       last 25 log lines:
       > ok   github.com/hashicorp/hcp/internal/pkg/auth      0.002s [no tests to run]
       > ok    github.com/hashicorp/hcp/internal/pkg/cmd       0.005s
       > ok      github.com/hashicorp/hcp/internal/pkg/flagvalue 0.002s
       > ok      github.com/hashicorp/hcp/internal/pkg/format    0.002s
       > ok      github.com/hashicorp/hcp/internal/pkg/heredoc   0.003s
       > ok      github.com/hashicorp/hcp/internal/pkg/iostreams 0.001s
       > ok      github.com/hashicorp/hcp/internal/pkg/profile   0.004s
       > ok      github.com/hashicorp/hcp/internal/pkg/table     0.002s
       > ok      github.com/hashicorp/hcp/internal/pkg/testing/promptio  0.001s [no tests to run]
       > ok    github.com/hashicorp/hcp/internal/pkg/versioncheck      0.004s
       > ok      github.com/hashicorp/hcp/internal/pkg/waypoint/agent    0.005s
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0
       > shrinking /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0/bin/hcp
       > shrinking /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0/bin/gendocs
       > shrinking /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0/bin/mvdocs
       > checking for references to /build/ in /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0...
       > patching script interpreter paths in /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0
       > stripping (with command strip and flags -S -p) in  /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 0.8.0 in the output of the command /nix/store/bfsl51gs7ml2fkry757n19hxgi3d2rky-hcp-0.8.0/bin/hcp version
       > failed to configure version checker: failed expanding HCP config directory path "~/.config/hcp/version_check_state.json": exec: "getent": executable file not found in $PATH
       > failed to instantiate HCP config: failed to resolve hcp's credential path: failed to resolve hcp's credential directory path: exec: "getent": executable file not found in $PATH
       For full logs, run 'nix log /nix/store/mkvvqzqmcn9xspbl4g5q1absgwnc0ikl-hcp-0.8.0.drv'.
```

Checking `$out/bin/hcp version` in `postInstall`. It looks like it tries to check for newer versions.

```
> failed to check for new version: failed to list recent releases: Get "https://api.releases.hashicorp.com/v1/releases/hcp": dial tcp: lookup api.rele
ases.hashicorp.com on [::1]:53: read udp [::1]:40251->[::1]:53: read: connection refused
> hcp v0.8.0 go1.23.4 amd64
```
