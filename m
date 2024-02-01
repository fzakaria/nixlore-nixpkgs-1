From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/security/wrappers: limit argv0 to 512 bytes
Date: Thu, 01 Feb 2024 18:18:08 +0000
Message-ID: <285587.rc1474908339@nixpkgs.nixlore.dev>
In-Reply-To: <285587.rc1474878927@nixpkgs.nixlore.dev>
References: <285587@nixpkgs.nixlore.dev> <285587.rc1474878927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285587#discussion_r1474908339
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -171,6 +171,7 @@ static int make_caps_ambient(const char *self_path) {
> 
>  int main(int argc, char **argv) {
>      ASSERT(argc >= 1);
> +    ASSERT(strlen(argv[0]) < 512);

Newly added comments look good, thanks!
