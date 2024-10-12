From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mdeditor: patch out polyfill.io usage, bump KaTeX
Date: Sat, 12 Oct 2024 14:56:42 +0000
Message-ID: <347565.rc1797715048@nixpkgs.nixlore.dev>
In-Reply-To: <347565.rc1797670566@nixpkgs.nixlore.dev>
References: <347565@nixpkgs.nixlore.dev> <347565.rc1797670566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347565#discussion_r1797715048
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mdeditor/Bump-KaTeX-and-replace-bootcdn-with-jsdelivr.patch b/pkgs/development/python-modules/django-mdeditor/Bump-KaTeX-and-replace-bootcdn-with-jsdelivr.patch
> @@ -0,0 +1,63 @@
> [...]
> ++++ b/mdeditor/static/mdeditor/js/editormd.js
> +@@ -4179,8 +4179,8 @@
> +     // 使用国外的CDN，加载速度有时会很慢，或者自定义URL
> +     // You can custom KaTeX load url.
> +     editormd.katexURL  = {
> +-        css : "//cdn.bootcdn.net/ajax/libs/KaTeX/0.3.0/katex.min",
> +-        js  : "//cdn.bootcdn.net/ajax/libs/KaTeX/0.3.0/katex.min"
> ++        css : "//cdn.bootcdn.net/ajax/libs/KaTeX/0.7.1/katex.min",

Yes, that's what this patch does. I split the version bump and the URL change into two separate commits. There are two patches in this patch.

I used [this feature](https://stackoverflow.com/questions/52884437/git-generate-a-single-patch-across-multiple-commits) to format the patch (instead of a plain git diff).
