From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-module-pomodoro: init at 0.2.1
Date: Tue, 07 Oct 2025 12:21:56 +0000
Message-ID: <411485.rc2410442089@nixpkgs.nixlore.dev>
In-Reply-To: <411485.patch.ab017c4d85dd@nixpkgs.nixlore.dev>
References: <411485@nixpkgs.nixlore.dev> <411485.patch.ab017c4d85dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411485#discussion_r2410442089
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-module-pomodoro/package.nix b/pkgs/by-name/wa/waybar-module-pomodoro/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-N1xuKml9cRDix0SOVBKJydTN35EKk+ohnXhInsMG3HY=";
> +
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +

```suggestion

  checkFlags = [
    "--skip=services::cache::tests::test_store_and_restore_mismatched_config"
  ];
  
```

This test seems to fail occasionally.
