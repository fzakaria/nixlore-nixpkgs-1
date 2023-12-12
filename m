From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 18:16:30 +0000
Message-ID: <273561.c1852569709@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852569709
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, @imincik. I did some digging of my own, and I think it's a problem with SIP. In one of the generated files (`python/core/build/_core/sip_corepart5.cpp`) I found the generated interop function for the faulty constructor, `init_type_QgsRuleBasedRenderer_Rule`. It contains a call to `sipParseKwdArgs()` with a string "pattern" which defines how arguments should be extracted. Now it's `"#J:|iiJ1J1J1b"`. I looked at both the parser and generator code, and I can't find what the colon should be doing, so given that the crash is in this function's descendant, I think this pattern string is the problem.
> 

@timlinux , any ideas ?
