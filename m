From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mdeditor: patch out polyfill.io usage, bump KaTeX
Date: Sun, 13 Oct 2024 17:34:20 +0000
Message-ID: <347565.rc1798468194@nixpkgs.nixlore.dev>
In-Reply-To: <347565.rc1797670566@nixpkgs.nixlore.dev>
References: <347565@nixpkgs.nixlore.dev> <347565.rc1797670566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347565#discussion_r1798468194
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

See further down in the file: https://github.com/tomodachi94/nixpkgs/blob/ced695af7883191ea40a96b5304e5794d3ce8110/pkgs/development/python-modules/django-mdeditor/Bump-KaTeX-and-replace-bootcdn-with-jsdelivr.patch#L35
