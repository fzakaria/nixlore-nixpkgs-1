From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/security/wrappers: limit argv0 to 512 bytes
Date: Thu, 01 Feb 2024 17:59:24 +0000
Message-ID: <285587.rc1474885995@nixpkgs.nixlore.dev>
In-Reply-To: <285587.rc1474878927@nixpkgs.nixlore.dev>
References: <285587@nixpkgs.nixlore.dev> <285587.rc1474878927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285587#discussion_r1474885995
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -171,6 +171,7 @@ static int make_caps_ambient(const char *self_path) {
> 
>  int main(int argc, char **argv) {
>      ASSERT(argc >= 1);
> +    ASSERT(strlen(argv[0]) < 512);

I would like to keep this constraint even after the CVE is gone, maintaining strictness in what we let through the wrappers as a matter of general practice. If anyone wants to see specifically why and when it was added, they can get it from git blame. I'm happy to add a comment about *that* itself, though.
