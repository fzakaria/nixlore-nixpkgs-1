From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Tue, 06 Aug 2024 20:51:38 +0000
Message-ID: <318614.rc1706098513@nixpkgs.nixlore.dev>
In-Reply-To: <318614.patch.d7c257035d5f@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.patch.d7c257035d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706098513
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
> @@ -2,6 +2,11 @@ preConfigurePhases="${preConfigurePhases:-} autoreconfPhase"
>  
>  autoreconfPhase() {
>      runHook preAutoreconf
> -    autoreconf ${autoreconfFlags:---install --force --verbose}
> +
> +    local flagsArray=()
> +    : "${autoreconfFlags:=--install --force --verbose}"

https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html

<dl>
<dt>`${<var>parameter</var>:=<var>word</var>}`</dt>
<dd>If <var>parameter</var>
is unset or null, the expansion of <var>word</var>
is assigned to <var>parameter</var>.
The value of <var>parameter</var> is then substituted.
Positional parameters and special parameters may not be assigned to
in this way.

<pre class="example">$ var=
$ : ${var:=DEFAULT}
$ echo $var
DEFAULT
</pre>
</dd>
</dl>
