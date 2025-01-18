From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wyoming-faster-whisper: 2.2.0 -> 2.4.0; wyoming-piper: 1.5.0 -> 1.5.2; python312Packages.wyoming: 1.5.4 -> 1.6.0
Date: Sat, 18 Jan 2025 11:17:42 +0000
Message-ID: <364274.rc1921046527@nixpkgs.nixlore.dev>
In-Reply-To: <364274.patch.94fb6085248b@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev> <364274.patch.94fb6085248b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274#discussion_r1921046527
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
> @@ -233,18 +277,35 @@ in
> [...]
> +                "--beam-size"
> +                options.beamSize
> +              ]
> +              ++ lib.optionals (options.initialPrompt != null) [
> +                "--initial-prompt"
> +                options.initialPrompt
> +              ]
> +              ++ options.extraArgs

I think this broke the module.
For those of us having extraArgs empty, because extraArgs has an escapeShellArgs applied to it,
this gives the error

while evaluating one of the elements to concatenate
         at /nix/store/mq2r64lsm5swkhad40wspwsb8z20lw4f-source/nixos/modules/services/home-automation/wyoming/faster-whisper.nix:307:15:
          306|               ]
          307|               ++ options.extraArgs
             |               ^
          308|             );

       error: expected a list but found a string: ""
