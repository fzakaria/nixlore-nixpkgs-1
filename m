From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rnnoise: 2021-01-22 -> 0.2
Date: Sat, 27 Apr 2024 20:46:43 +0000
Message-ID: <305348.rc1581904694@nixpkgs.nixlore.dev>
In-Reply-To: <305348.rc1573255560@nixpkgs.nixlore.dev>
References: <305348@nixpkgs.nixlore.dev> <305348.rc1573255560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305348#discussion_r1581904694
X-GitHub-Login: JohnRTitor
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

@toastal thanks for the feedback but considering there is also a `modelVersion`, I can't put the actual `modelUrl` above in the inputs, since doing so would also allow overriding the `modelVersion` as well. Which should not be, considering they are mutually exclusive option. I think it would be best to implement it this way. https://github.com/NixOS/nixpkgs/pull/305348/commits/6d0941464923786d6405d952ad62bf6023de8c21
