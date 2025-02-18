From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Tue, 18 Feb 2025 18:33:42 +0000
Message-ID: <360893.rc1960300563@nixpkgs.nixlore.dev>
In-Reply-To: <360893.patch.b0228141998d@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev> <360893.patch.b0228141998d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#discussion_r1960300563
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
> +    description = "Multi-backend implementation of SYCL for CPUs and GPUs";
> +    mainProgram = "acpp";
> +    maintainers = with maintainers; [ yboettcher ];
> +    broken = rocmSupport && !(lib.versionAtLeast rocmPackages.clr.version "6.3.1");

```suggestion
    broken = rocmSupport && strings.versionOlder rocmPackages.clr.version "6.3.1";
```
