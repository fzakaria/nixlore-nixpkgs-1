From: "Mardon-programm" <Mardon-programm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove uses of 2to3 (removed in Python 3.13)
Date: Sat, 28 Nov 2026 16:03:25 +0000
Message-ID: <413845.c7241940299@nixpkgs.nixlore.dev>
In-Reply-To: <413845@nixpkgs.nixlore.dev>
References: <413845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413845#issuecomment-7241940299
X-GitHub-Login: Mardon-programm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #413845 the 2to3 removals leave converted files unchecked — the same failure mode as bioconda#68921, where 2to3 aborted with UnicodeDecodeError but the build stayed green. Our free gate turns a dropped public symbol into exit 1; on the Zope migration it caught 2 such deletions.

Zope report: https://omnimigrate-landing.vercel.app/demand/docs/reports/zope_report.md

Share one converted file and we will return a one-file contract report within 24 hours. MIT gate: https://github.com/Mardon-programm/OmniMigrate_Contract_check
