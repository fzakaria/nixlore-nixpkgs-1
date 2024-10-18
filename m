From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.2.2 -> 11.2.2+security-01, fix CVE-2024-9264
Date: Fri, 18 Oct 2024 11:39:39 +0000
Message-ID: <349364.c2422271216@nixpkgs.nixlore.dev>
In-Reply-To: <349364@nixpkgs.nixlore.dev>
References: <349364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349364#issuecomment-2422271216
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana since published an blog article with a few details:

https://grafana.com/blog/2024/10/17/grafana-security-release-critical-severity-fix-for-cve-2024-9264/

> Impacted versions: Grafana >= v11.0.0 (all v11.x.y are impacted)

(so stable with 10.4 is not affected)

> to be exploitable, the DuckDB binary must be accessible through the PATH of the Grafana process’ environment. The DuckDB binary is not packaged with Grafana by default, so to be exploitable, the system must have DuckDB installed and included in Grafana’s PATH. If DuckDB is not present, the system is not vulnerable.

> The CVSS v3.1 score for this vulnerability is [9.9 Critical](https://nvd.nist.gov/vuln-metrics/cvss/v3-calculator?vector=AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H&version=3.1).

It doesn't look like nixos is shipping `duckdb` by default with grafana either so by default we should be good ... at least i think so :see_no_evil: 
Of course the update should be applied timely either way.
