From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Tue, 21 Jul 2026 08:54:21 +0000
Message-ID: <356387.c5032014805@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5032014805
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more triage for most currently unaddressed items (some of these look trivial to fix):

- `io`: [likely a historic transitive dependency](https://github.com/search?q=repo%3AIoLanguage%2Fio%20pcre&type=code) which can just be removed from the `io` build recipe, but we are on a 7 years outdated commit and should probably consider dropping
- `ivan`: [waiting for upstream](https://github.com/Attnam/ivan/pull/661)
- `leafnode`: I sent an email to the dev, just out of curiosity. The dev version of 2.x is currently pinned to 2014 (!), the website is dead. Development seems to have continued in https://gitlab.com/leafnode-2/leafnode-2/-/tags and seems to [partially support pcre2](https://gitlab.com/leafnode-2/leafnode-2/-/commit/4c1ff60a52553d17ce1705dcff8740704506f4a2). We may still want to consider a drop seeing as noone cared about this in the past 12 years.
- `libgaminggear`: No mention of `pcre` in the code base, probably an unused dependency that can just be removed
- `libmodescurity`: https://github.com/owasp-modsecurity/ModSecurity/blob/7ea9fefbe0ba409d8733b4d682c8c4c059cd028d/README.md?plain=1#L108-L111, should be trivial to just replace pcre with pcre2
- `monotone`: [likely an unused dependency](https://github.com/search?q=repo%3A7c6f434c%2Fmonotone-mirror%20pcre&type=code) that can be trivially removed
- `obconf-qt`: [likely an unused dependency](https://github.com/search?q=repo%3Alxqt%2Fobconf-qt%20pcre&type=code) that can be trivially removed
- `proxysql`: waiting for upstream https://github.com/sysown/proxysql/issues/2965
- `tengine-modsecurity` what even is this? I can't find it at all
