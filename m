From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Fri, 28 Mar 2025 18:32:48 +0000
Message-ID: <392817.rc2019151968@nixpkgs.nixlore.dev>
In-Reply-To: <392817.patch.2da806bb5025@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.patch.2da806bb5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2019151968
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bitbox-bridge.nix b/nixos/tests/bitbox-bridge.nix
> @@ -0,0 +1,27 @@
> [...]
> +  testPort = 8179;
> +in
> +{
> +  name = "bitbox-bridge";
> +  meta.maintainers = with lib.maintainers; [
> +    izelnakri
> +    tensor5
> +  ];

Humm, tests seem to fail on other platforms, that's expected without systemd and such.

Would be better to set a `meta.platforms` attribute here, however, not many tests seem to [set it](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20platforms%20path%3Anixos%2Ftests%2F*.nix&type=code).

```suggestion
  meta.maintainers = with lib.maintainers; [
    izelnakri
    tensor5
  ];
  meta.platforms = lib.platforms.linux;
```

Test on `aarch64-linux` can be ignored as it failed due to configuration issues: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14134406559/job/39602535338
