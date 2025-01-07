From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Tue, 07 Jan 2025 09:49:15 +0000
Message-ID: <287593.rc1905186660@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1904002468@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1904002468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1905186660
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  ldflags = [
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.tag}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script {

> `autobrrctl version` checks for the most recent version and prints it after the current version. So I think `versionCheckHook` would always succeed, even if the actual version is incorrect.

In a regular build that's correct, but thankfully the nix sandbox disallows networking during most of the build time. From the output you can see the local version and it failing to fetch the latest version:

```console
autobrr> Executing versionCheckPhase                                                                                                                                                                              
autobrr> Successfully managed to find version 1.56.1 in the output of the command /nix/store/nmvccjllygw5l539gmcdra6il0nzb34c-autobrr-1.56.1/bin/autobrrctl version                                               
autobrr> Version: 1.56.1                                                                                                                                                                                          
autobrr> Commit: v1.56.1                                                                                                                                                                                          
autobrr> Build:                                                                                                                                                                                                   
autobrr> Failed to fetch latest release from api: Get "https://api.autobrr.com/repos/autobrr/autobrr/releases/latest": dial tcp: lookup api.autobrr.com on [::1]:53: read udp [::1]:58973->[::1]:53: read: connect
ion refused                                                                                                                                                                                                       
autobrr> Finished versionCheckPhase  
```
