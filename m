From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-68->6.9.13-10, fix build
Date: Thu, 16 May 2024 08:56:59 +0000
Message-ID: <312006.c2114577901@nixpkgs.nixlore.dev>
In-Reply-To: <312006@nixpkgs.nixlore.dev>
References: <312006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312006#issuecomment-2114577901
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit unhappy about the state of CVE discoverability for that package myself, what I did was best-effort without investigating each potential CVE fix in detail, while also staying on the safe side.
The most important point is thah **the package is still marked as insecure**, so whoever uses it hopefully is aware what they're doing when using it nonetheless. At the same time, keeping it availabe in nixpkgs is a worthwhile investment of resources, as it's still getting updates and there are still downstream users relying on that legacy lib, especially in the wider ecosystem outside nixpkgs.

Vulnix pulls the list of vulnerabilities directly from the NIST database, so it's likely on the safer side when it comes to CVEs reported, but might lack information about resolved CVEs when that information has not been properly added to that db or when only imagemagick7 has been reported as fixed, despite the fix being later backported.
I also tried directly looking into the NIST NVD database directly by [searching for vulnerabilities with the corresponding CPE](https://nvd.nist.gov/vuln/search/results?form_type=Basic&results_type=overview&query=cpe%3A2.3%3Aa%3Aimagemagick%3Aimagemagick%3A6.9.13-10%3A*%3A*%3A*%3A*%3A*%3A*%3A*&search_type=all&isCpeNameSearch=true). This even yields 41 results.

Unfortunately, the CVE details at the project side are pretty much nonexistent. I went through the whole commit log since the release I am upgrading from, but that barely yielded any information on resolved CVEs.
