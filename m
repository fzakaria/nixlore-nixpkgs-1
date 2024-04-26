From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 22:29:21 +0000
Message-ID: <301354.rc1581587229@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581478932@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581478932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581587229
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c b/pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c
> @@ -0,0 +1,82 @@
> [...]
> +ATF_TC_HEAD(test_cp932_eucjp, tc)
> +{
> +    atf_tc_set_md_var(tc, "descr", "regression test for CP932 to EUC-JP conversion");
> +}
> +ATF_TC_BODY(test_cp932_eucjp, tc)
> +{
> +    char expected[] = "\xc9\xbd\xa4\xc0\xa4\xe8\x5c\xb4\xc1\xbb\xfa\x2e\x74\x78\x74";
> +    size_t expected_length = sizeof(expected) - 1;

`sizeof` of a `char[]` initialized with a string literal in C includes the `\0` string terminator, but the length shouldn’t include the terminator.
