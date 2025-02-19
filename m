From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] poco: 1.13.3 -> 1.14.1; fix build with new poco in dependent packages
Date: Wed, 19 Feb 2025 07:07:02 +0000
Message-ID: <383163.c2667688210@nixpkgs.nixlore.dev>
In-Reply-To: <383163@nixpkgs.nixlore.dev>
References: <383163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383163#issuecomment-2667688210
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi Running this command after I've built litebrowser on this branch, I get this result:
> 
> ```shell
> ❯ nix-store --query --graph (nix-instantiate -A litebrowser --system aarch64-linux) &| rg utf8
> "kq1w8y2ciyqxkz59x8xqisnc8yvd817w-utf8proc-2.10.0.drv" -> "fv4ay05c9hn3ip9y9jdrwjn3c80hj2pj-poco-1.14.1.drv" [color = "magenta"];
> ```
> 
> Does that mean that indeed litebrowser does contain utf8proc here?

No, it only means that `poco` now depends on `utf8proc`. What fails if you don't add it?  `litebrowser`? And how does it fail?
