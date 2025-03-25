From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: support and enable __structuredAttrs in elisp build helpers
Date: Tue, 25 Mar 2025 12:56:33 +0000
Message-ID: <387193.c2751172572@nixpkgs.nixlore.dev>
In-Reply-To: <387193@nixpkgs.nixlore.dev>
References: <387193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387193#issuecomment-2751172572
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Any idea how a dependency can be added to an emacs package after this change? I used to have:

```
package.overrideAttrs (old: {
  packageRequires = old.packageRequires ++ [ d ];
  propagatedBuildInputs = old.propagatedBuildInputs ++ [ d ];
  propagatedUserEnvPkgs = old.propagatedUserEnvPkgs ++ [ d ];
})
```

But now it doesn't work. If I got it right `propagatedUserEnvPkgs` isn't properly updated as I can't see `propagated-user-env-packages` in the package output at all.
