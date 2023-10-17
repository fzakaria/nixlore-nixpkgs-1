From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.chapterskip: init at unstable-2022-09-08
Date: Tue, 17 Oct 2023 16:50:13 +0000
Message-ID: <261642.rc1362465904@nixpkgs.nixlore.dev>
In-Reply-To: <261642.rc1362352826@nixpkgs.nixlore.dev>
References: <261642@nixpkgs.nixlore.dev> <261642.rc1362352826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261642#discussion_r1362465904
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/chapterskip.nix b/pkgs/applications/video/mpv/scripts/chapterskip.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev   = "b26825316e3329882206ae78dc903ebc4613f039";
> +    hash  = "sha256-OTrLQE3rYvPQamEX23D6HttNjx3vafWdTMxTiWpDy90=";
> +  };
> +  outputHash = "sha256-VjaJRfRUoOniN9+zn2HFDv804arcDGQMlcQG8VWMG+o=";
> +  outputHashMode = "recursive";
> +
> +  dontBuild = true;
> +  preferLocalBuild = true;

It only affects distributed build, not the use of substitutors; quoting [the documentation]:
> If this attribute is set to true and [distributed building is enabled](https://nixos.org/manual/nix/unstable/advanced-topics/distributed-builds), then, if possible, the derivation will be built locally instead of forwarded to a remote machine. This is appropriate for trivial builders where the cost of doing a download or remote build would exceed the cost of building locally.

[the documentation]: https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-preferLocalBuild
