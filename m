From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: Fix runtime TLS connection to package.elm-lang.org
Date: Mon, 16 Jun 2025 18:52:17 +0000
Message-ID: <414495.c2977721084@nixpkgs.nixlore.dev>
In-Reply-To: <414495@nixpkgs.nixlore.dev>
References: <414495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414495#issuecomment-2977721084
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/security

This change downgrades the version of the Haskell `tls` library used by the Elm compiler to one that's 2 years old and still supports deprecated TLS 1.0 and 1.1 protocols (removed in newer versions of the library). Thankfully, it seems the server in this case is not using those protocols, but the error occurs because the server does not support [RFC 7627, aka Extended Master Secret (EMS)](https://www.rfc-editor.org/rfc/rfc7627), which the `tls` library requires by default as of 2.0.0.

I think downgrading the `tls` library is not the right solution and poses a security threat to users of Elm package management. For that reason, it seems necessary to me to mark the `tls` library in this PR with `knownVulnerabilities` indicating the risk.

An alternative solution would be to patch the Elm compiler to disable EMS when it uses the `tls` library. I'm not 100% sure, but EMS does not seem relevant to the security of the Elm compiler, so it may be that disabling that would allow it to use the up-to-date version of `tls` without adding `knownVulnerabilities`.

---

Finally, it seems abundantly clear that Elm is no longer properly maintained upstream. The compiler repo itself was last committed to almost two years ago. It does not seem appropriate for nixpkgs to include packages like this that are not maintained and require security downgrades to package. I understand there is still an active elm community, but until that community revives maintenance on its core tools and infrastructure, I think removal from nixpkgs could very well be the right decision.
