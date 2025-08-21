From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Thu, 21 Aug 2025 07:58:21 +0000
Message-ID: <376292.r3139494453@nixpkgs.nixlore.dev>
In-Reply-To: <376292@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#pullrequestreview-3139494453
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this PR on master

I was able to fix the previous weirdness with creating a python environment in `propagatedBuildInputs` by moving the `wrapPythonProgramsIn` call to `postFixup`, similar to what `buildPythonApplication` does by default. This ensures that flags from other hooks are actually added to `makeWrapperArgs` in the `preFixup` phase (I believe this wasn't happening before since `makeWrapper` was being called prior to other `preFixup` hooks that did this)
