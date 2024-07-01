From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 01 Jul 2024 23:13:21 +0000
Message-ID: <272380.r2152309179@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#pullrequestreview-2152309179
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow! I hope this can be merged soon. I'm eager to see the ugly ad-hoc hacks around Java software finally get cleaned up, and this just simply looks great from my PoV.

I did a bit of testing.

### On NixOS
- Ghidra: builds + works
- Ghidra with extension: builds + works
- JD GUI: builds + works
- Stirling PDF: builds + works

No problems here. Excellent.

### On macOS:
- Ghidra: [build fails](https://gist.github.com/jchv/548e17c82893a0379ce8c63fec391afd). (It works on macOS on master as of this writing.)
- JD GUI: [build fails](https://gist.github.com/jchv/72b98e782a5b5315282e0b43656051e7) (It works on macOS on master as of this writing.)
- Stirling PDF: [build fails](https://gist.github.com/jchv/fe1e28fad508402c824923308c462e2a) (It works on macOS master as of this writing.)

So, it looks like there are some issues getting this to work on macOS. The Ghidra one I'm not so sure about, but the JD GUI and Stirling PDF logs seem to suggest that `__darwinAllowLocalNetworking` needs to be set. **Indeed, setting `__darwinAllowLocalNetworking = true` on the derivations does actually fix the builds.** So I guess that's something the hook may need to handle somehow. Ghidra already has `__darwinAllowLocalNetworking = true`, so it is clearly failing for a different reason on macOS.

---

That said, I am still very eager to see this merged, as it is a massive improvement over the status quo. It will certainly make packaging all kinds of software much easier and less ugly. Packaging more third-party Ghidra extensions would be great; currently I believe the ones in nixpkgs are all just the ones in the Ghidra tree, in terms of actual Java extensions, so they skirt around the Gradle problem.

I have one minor comment regarding the documentation though.
