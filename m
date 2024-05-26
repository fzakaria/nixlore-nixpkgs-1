From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 26 May 2024 18:31:54 +0000
Message-ID: <314450.rc1615306559@nixpkgs.nixlore.dev>
In-Reply-To: <314450.patch.55291de14661@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev> <314450.patch.55291de14661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#discussion_r1615306559
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +, vulkanSupport ? true
> +, vulkan-loader
> +
> +, metalSupport ? stdenv.isDarwin && stdenv.isAarch64
> +
> +, march ? ""
> +, mtune ? ""

Shouldn't we leave a comment here like this one:

```
# You can find list of x86_64 options here: https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
# For ARM here: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html
# If you set "march" to "native", specify "mtune" as well; otherwise, it will be set to "generic". (credit to: https://lemire.me/blog/2018/07/25/it-is-more-complicated-than-i-thought-mtune-march-in-gcc/)
# For example, if you have an AMD Ryzen CPU, you will set "march" to "x86-64" and "mtune" to "znver2"
```

Showing what options are possible?
