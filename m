From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Thu, 10 Jul 2025 15:00:03 +0000
Message-ID: <409797.c3057829883@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3057829883
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "useful source of truth" - ok, what will you do with a source of truth? will you upload it for CVE search, or can you name a different use case?

Yes, that is correct, our main use case is to use this data to narrow search parameters for new CVEs. My assumption is that the more specific query we send to the database, the less false positives we would get.

> I tried to outline that a list is required because company A can request a CVE for company B software. e.g. Redhat can request a CVE for libxml2, do you think Redhat cares about any guideline? CPE's are usually not created for each release, they are created / requested once necessary (e.g. for a published CVE). Research will not help how CPE's are usually created, because the next person will do it different.

Could you please provide some examples of how these CPEs evolve in the lifetime of a CVE? I assumed that while CVE might be associated with some downstream vendor's CPE at first, it will always eventually get a specific "upstream" CPE if it affects upstream code.

> Putting the burden onto nixpkgs package maintainer to study a complex CPE documentation about which field is to get filled with what is wish-thinking.

I only expect them to check NVD's CPE dictionary to see how these CPEs actually look like for their specific package. They would have to get at least the vendor name anyway. I don't expect them to dive deep into the politics of CPE allocation.

> [CVE-2025-49796](https://bugzilla.redhat.com/show_bug.cgi?id=2372385) https://gitlab.gnome.org/GNOME/libxml2/-/issues/933#note_2467917

I don't see any mentions of CPEs in these links or related NVD entry. Could you please clarify what they exemplify?

> i can just state: i stop trying to convince you, feel free to add potentialCPEs which should always get filled. For the sake of getting the checkmark, please merge this PR and gather your experience on your own.

I see that this discussion frustrates you, and I am sorry about that. It is definitely my failure to communicate properly. I have started this PR because the discussion in https://github.com/NixOS/nixpkgs/issues/354012 got stuck waiting on someone to come up with a prototype. I do not assume that I have more experience in this area than you or others involved in tracking security vulnerabilities in Nixpkgs. I base my assumptions in this discussion on my limited research into NVD, your comments and occasional discussions with @fricklerhandwerk and want to get as much clarity as possible to get this PR to a useful state.

I assure you that my intention is not to get some PR into Nixpkgs, but rather to make one step towards improving this area in Nixpkgs.

---

I've removed the defaults from `cpe` field and added `potentialCPEs` field that includes all possible combinations based on helper functions from library. There were a bunch errors on the CI, here's the full diff: https://github.com/NixOS/nixpkgs/compare/86555a3071096182a1e4bddd52046d98aa160b06..d4465d62d4039923338a54677ac46fe1ea69a9a6
