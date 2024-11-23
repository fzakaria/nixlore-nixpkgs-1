From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk-flutter 1.3.2
Date: Sat, 23 Nov 2024 08:17:07 +0000
Message-ID: <356734.c2495396065@nixpkgs.nixlore.dev>
In-Reply-To: <356734@nixpkgs.nixlore.dev>
References: <356734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356734#issuecomment-2495396065
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my side is not fixed : @gepbird
> 
> ```
> substituteInPlace called without any files to operate on (files must come before options!)
> error: builder for '/nix/store/srn6vsc77gqg5spnz0zwy9gzg3w660pc-rustdesk-1.3.2-package-config-with-root.json.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/z585a6pjn37rqd1vmid58spbvmvb3mjs-rustdesk-1.3.2.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/gbkdwf5bjzwdlx9ficc6q3finyp596k4-man-paths.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/vnvxsz28p87hbf8w5zh5c3s156a3y702-rustdesk-1.3.2_fish-completions.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/m1lry243br3wf9csv8fi85i1bksxyc0i-system-path.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/f192bvsn42disachbmgkfc4cncszaxgp-nixos-system-nixos-24.11beta708443.057f63b6dc1a.drv' failed to build
> ```

@liberodark It's only fixed on the unstable and 24.05 channel, most likely you're using the 24.11 which will only work in a few days, you can track the progress here: https://nixpk.gs/pr-tracker.html?pr=356694 (wait until all the circles are green).

To run rustdesk from unstable, you can use this command: `nix run github:NixOS/nixpkgs/nixos-unstable#rustdesk-flutter --extra-experimental-features nix-command --extra-experimental-features flakes`. Let me know if you have further issues or questions :)
