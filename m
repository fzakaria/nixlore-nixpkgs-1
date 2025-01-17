From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPEs in package metadata for better vulnerability tracking
Date: Fri, 17 Jan 2025 22:31:22 +0000
Message-ID: <354012.c2599318263@nixpkgs.nixlore.dev>
In-Reply-To: <354012@nixpkgs.nixlore.dev>
References: <354012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354012#issuecomment-2599318263
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 RaitoBezarius

@nikstur which milestones do you envision for this discussion here? IMHO you should be able to kick off the ball

~~side remark, not directly related to this proposal here / CPE's:
not all projects have a CPE for vulnerability tracking. we use e.g. blackduck within our company which accepts an vendor independent purl="pkg:github/org/repo" as well. At least it should get considered for guessing identifier for security checkups on top.~~

After careful thoughts, i think the CPE approach will not cover all cases (including vulnerability and IP tracking through 3rd party software like blackduck / whitesource / ...)

1) recent rsync CVE, not published for CPE: https://www.heise.de/en/news/Six-bugs-in-rsync-server-fixed-one-of-them-critical-10244290.html -> https://nvd.nist.gov/vuln/detail/cve-2024-12084
2) CPE's are not uptodate, last known version 3.2.4 and current rsync version in nixpkgs is 3.3.0 (upstream 3.4.0): https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&orderBy=CPEURI&keyword=cpe%3A2.3%3Aa%3Asamba%3Arsync%3A*%3A*%3A*%3A*%3A*%3A*%3A*%3A*&status=FINAL%2CDEPRECATED&startIndex=180
3) as said, not all parties have CPE's, e.g. nixpkgs.openstackclient, which ends up with sbomnix in `cpe:2.3:a:python3.11-python-openstackclient-7.2.0:python3.11-python-openstackclient-7.2.0` which will still be broken once you specify `vendor`

therefore we need an CPE + PURL approach (PURL = [pypi, gem, github, gitlab, ....], excluding binary packages like deb/rpm/.... see https://github.com/package-url/purl-spec/blob/master/PURL-TYPES.rst)
```
meta = {
    # names are tentative
    tracking-information.v1 = {
       vendor = "systemd_project";
       purl = "pkg:pypi/openstackclient";
       supportedSystems = platforms;
       featureSets = mesonFlagsToFeatureSets mesonFlags;
    };
```
which will end up in

```
meta.cpe = lib.deriveCPE meta.tracking-information.v1 version;
meta.purl = lib.derivePackageUrl meta.tracking-information.v1 version;
```
