From: "dvdkon" <dvdkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS PyQGIS bug/crash regression
Date: Tue, 12 Dec 2023 17:38:21 +0000
Message-ID: <273561.c1852503058@nixpkgs.nixlore.dev>
In-Reply-To: <273561@nixpkgs.nixlore.dev>
References: <273561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273561#issuecomment-1852503058
X-GitHub-Login: dvdkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @imincik. I did some digging of my own, and I think it's a problem with SIP. In one of the generated files (`python/core/build/_core/sip_corepart5.cpp`) I found the generated interop function for the faulty constructor, `init_type_QgsRuleBasedRenderer_Rule`. It contains a call to `sipParseKwdArgs()` with a string "pattern" which defines how arguments should be extracted. Now it's `"#J:|iiJ1J1J1b"`. I looked at both the parser and generator code, and I can't find what the colon should be doing, so given that the crash is in this function's descendant, I think this pattern string is the problem.

I'm trying to build QGIS with a different version of SIP, but the latest 6.8.0 [doesn't seem to work right now](https://github.com/qgis/QGIS/issues/55481).

**EDIT**: SIP 6.8.1 was *just* released, so I'll try with that.
