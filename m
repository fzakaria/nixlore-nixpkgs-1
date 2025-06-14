From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release: build insecure packages
Date: Sat, 14 Jun 2025 20:13:40 +0000
Message-ID: <351429.c2973136620@nixpkgs.nixlore.dev>
In-Reply-To: <351429@nixpkgs.nixlore.dev>
References: <351429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351429#issuecomment-2973136620
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also how much does knownVulnerabilities protect us really? It is usually set afterwards at which point we already build the code on the builders probably at least once. Do we just hope no one knew how to exploit the vulnerability before we set it and hopefully no old job is restarted?

I think that's quite important of an observation. The only way I can imagine a supply-chain attack to happen is from *within*, aka the bad code needs to be already committed and actively run by the builders. I don't see *any* reason to believe that building an insecure package (without malicious code targeting an attack in it!) on the builders would allow attacking the builders from the outside (or from other packages). Thus, we would need to guarantee to not build insecure packages *ever*. But how likely is it, that we're marking a package as insecure *before* we update to the insecure version?

It's the opposite: In the *vast* majority of cases, we will consider a package secure and build it - until bugs are found *in existing code*. But at this stage, we have already built this code so often on the builders.

---

Thus, I think this comes down to two things:
- Do we want to spend the resources on it?
- Do we want to *encourage* using insecure packages?

The status-quo makes it **possible, but annoying** to use insecure packages. Without knowing more about the specific vulnerabilities or the specific situation that applies to a user, it's impossible to judge whether it's OK to use or not. And in that case, we should certainly err on the side of caution.

Long build times are probably more effective communicating the "you might need to look into this for your specific use-case" compared to warnings only. So, I'd say that's a good thing.

---

> I also find it really hard to justify to anyone why they need to compile a software with the reasoning that the software is just EOL in the release cycle.

Is that happening? The docs for `knownVulnerabilities` that I read are this:

> A list of known vulnerabilities affecting the package, usually identified by CVE identifiers.

Being EOL doesn't strike me as a "known vulnerability" in itself. In fact quite the opposite, "potentially an unknown vulnerability".
