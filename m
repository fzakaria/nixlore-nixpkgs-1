From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: init at 0.3.7
Date: Fri, 15 Mar 2024 15:08:44 +0000
Message-ID: <288450.rc1526433975@nixpkgs.nixlore.dev>
In-Reply-To: <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
References: <288450@nixpkgs.nixlore.dev> <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288450#discussion_r1526433975
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix

By default, `vale-ls` downloads a copy of `vale` to use. I don't think that's desirable, since we already package `vale` in nixpkgs.

I think it would be best to wrap the executable to (a) set the initialization parameter `installVale` to false and (b) add nixpkgs' copy of `vale` to PATH.

Relevant documentation:
https://vale.sh/docs/integrations/guide/#vale-ls
