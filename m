From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 20 Apr 2024 11:34:33 +0000
Message-ID: <305348.rc1573255560@nixpkgs.nixlore.dev>
In-Reply-To: <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.patch.614eb0b602d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1573255560
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise/default.nix b/pkgs/development/libraries/rnnoise/default.nix
> @@ -1,16 +1,27 @@
> [...]
> -    rev = "1cbdbcf1283499bbb2230a6b0f126eb9b236defd";
> -    sha256 = "1y0rzgmvy8bf9a431garpm2w177s6ajgf79y5ymw4yb0pik57rwb";
> +    rev = "v${version}";
> +    hash = "sha256-Qaf+0iOprq7ILRWNRkBjsniByctRa/lFVqiU5ZInF/Q=";
>    };
>  
> +  # Copy from https://raw.githubusercontent.com/xiph/rnnoise/v${version}/model_version
> +  model_version = "0b50c45";

Unsure… but it feels like there might be a better UX in here if a user could override the model as an input. Something is a bit off with it being static, but I can’t quite put my finger on it. Separate output? Put the model in `development/libraries/rnnoise/model.nix`? Do you have any UX concerns?
