From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canon-cups-ufr2: Rework build script with RPM spec
Date: Thu, 27 Feb 2025 16:23:53 +0000
Message-ID: <381315.rc1973931821@nixpkgs.nixlore.dev>
In-Reply-To: <381315.patch.6a289bafb98f@nixpkgs.nixlore.dev>
References: <381315@nixpkgs.nixlore.dev> <381315.patch.6a289bafb98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381315#discussion_r1973931821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch b/pkgs/by-name/ca/canon-cups-ufr2/replace_incorrect_int_with_char.patch
> @@ -0,0 +1,11 @@
> +--- ./cnrdrvcups-lb-6.00/cngplp/cngplpmod/execjob.c	2024-01-08 04:18:42.000000000 +0100
> ++++ ./cnrdrvcups-lb-6.00/cngplp/cngplpmod/execjob.c	2024-08-06 17:13:52.234522912 +0200
> +@@ -1161,7 +1161,7 @@
> + 			ptr_param += num;
> + 			list_num += num;
> + 			if (strlen(ppd_opt->job_result_notice_address) > 0){
> +-				num = add_param_int(ptr_param, kPPD_Items_CNJobResultNoticeAddress, ppd_opt->job_result_notice_address);
> ++				num = add_param_char(ptr_param, kPPD_Items_CNJobResultNoticeAddress, ppd_opt->job_result_notice_address);

Why not
```nix
substituteInPlace cnrdrvcups-lb-6.00/cngplp/cngplpmod/execjob.c \
  --replace-fail "add_param_int" "add_param_char"
```
?
