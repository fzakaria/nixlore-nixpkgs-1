From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: Fix performance regressions introduced in #294347
Date: Mon, 01 Apr 2024 02:32:11 +0000
Message-ID: <300177.c2029053153@nixpkgs.nixlore.dev>
In-Reply-To: <300177@nixpkgs.nixlore.dev>
References: <300177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300177#issuecomment-2029053153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

comparison of this change (opt), patch reverted (unopt) and unopt revert (before). median of 5 runs using local meta checks (x64-linux only).

|          name          |    before     |     unopt     |      opt      |
|------------------------|---------------|---------------|---------------|
| cpuTime                | 128.21        | 133.93        | 131.94        |
| envs.bytes             | 6577933176    | 7090432912    | 7089095808    |
| envs.elements          | 345162663     | 374300258     | 374201006     |
| envs.number            | 238539492     | 256001928     | 255967985     |
| gc.heapSize            | 18928824320   | 19985793024   | 19985793024   |
| gc.totalBytes          | 40469879104   | 43413791152   | 43407905792   |
| list.bytes             | 778152264     | 819291024     | 819291024     |
| list.concats           | 17173345      | 17992679      | 17992679      |
| list.elements          | 97269033      | 102411378     | 102411378     |
| nrAvoided              | 275230098     | 295060652     | 295026708     |
| nrFunctionCalls        | 219458953     | 234732209     | 234732209     |
| nrLookups              | 113944117     | 123621375     | 123553424     |
| nrOpUpdateValuesCopied | 602605428     | 639235093     | 639235093     |
| nrOpUpdates            | 28310008      | 31468152      | 31468152      |
| nrPrimOpCalls          | 121898431     | 128384775     | 128384775     |
| nrThunks               | 337764428     | 366305855     | 366172660     |
| sets.bytes             | 13798853440   | 14793914880   | 14793914880   |
| sets.elements          | 809401006     | 865106113     | 865106113     |
| sets.number            | 53027334      | 59513567      | 59513567      |
| sizes.Attr             | 16            | 16            | 16            |
| sizes.Bindings         | 16            | 16            | 16            |
| sizes.Env              | 16            | 16            | 16            |
| sizes.Value            | 24            | 24            | 24            |
| symbols.bytes          | 2322871       | 2323547       | 2323560       |
| symbols.number         | 167259        | 167328        | 167329        |
| values.bytes           | 10519975920   | 11346920592   | 11343725400   |
| values.number          | 438332330     | 472788358     | 472655225     |

---

and percentages: `unopt % = (unopt - baseline) / baseline * 100`. `opt % = (opt - baseline) / baseline * 100`

|          name          |   baseline    | unopt % | opt % |
|------------------------|---------------|---------|-------|
| cpuTime                | 128.21        | 4.46    | 2.91  |
| envs.bytes             | 6577933176.0  | 7.79    | 7.77  |
| envs.elements          | 345162663.0   | 8.44    | 8.41  |
| envs.number            | 238539492.0   | 7.32    | 7.31  |
| gc.heapSize            | 18928824320.0 | 5.58    | 5.58  |
| gc.totalBytes          | 40469879104.0 | 7.27    | 7.26  |
| list.bytes             | 778152264.0   | 5.29    | 5.29  |
| list.concats           | 17173345.0    | 4.77    | 4.77  |
| list.elements          | 97269033.0    | 5.29    | 5.29  |
| nrAvoided              | 275230098.0   | 7.21    | 7.19  |
| nrFunctionCalls        | 219458953.0   | 6.96    | 6.96  |
| nrLookups              | 113944117.0   | 8.49    | 8.43  |
| nrOpUpdateValuesCopied | 602605428.0   | 6.08    | 6.08  |
| nrOpUpdates            | 28310008.0    | 11.16   | 11.16 |
| nrPrimOpCalls          | 121898431.0   | 5.32    | 5.32  |
| nrThunks               | 337764428.0   | 8.45    | 8.41  |
| sets.bytes             | 13798853440.0 | 7.21    | 7.21  |
| sets.elements          | 809401006.0   | 6.88    | 6.88  |
| sets.number            | 53027334.0    | 12.23   | 12.23 |
| sizes.Attr             | 16.0          | 0.0     | 0.0   |
| sizes.Bindings         | 16.0          | 0.0     | 0.0   |
| sizes.Env              | 16.0          | 0.0     | 0.0   |
| sizes.Value            | 24.0          | 0.0     | 0.0   |
| symbols.bytes          | 2322871.0     | 0.03    | 0.03  |
| symbols.number         | 167259.0      | 0.04    | 0.04  |
| values.bytes           | 10519975920.0 | 7.86    | 7.83  |
| values.number          | 438332330.0   | 7.86    | 7.83  |
