From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: Fix performance regressions introduced in #294347
Date: Mon, 01 Apr 2024 16:16:59 +0000
Message-ID: <300177.c2030081486@nixpkgs.nixlore.dev>
In-Reply-To: <300177@nixpkgs.nixlore.dev>
References: <300177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300177#issuecomment-2030081486
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what about making it default to an empty list instead? i think that more appropriately expresses the semantic of "no value", and should be easier to process.

about the same

|          name          |   baseline    | unopt % | opt % | no-attrs % | no-attrs-list % |
|------------------------|---------------|---------|-------|------------|-----------------|
| cpuTime                | 128.21        | 4.46    | 2.91  | -0.64      | -0.48           |
| envs.bytes             | 6577933176.0  | 7.79    | 7.77  | 0.18       | 0.2             |
| envs.elements          | 345162663.0   | 8.44    | 8.41  | 0.16       | 0.18            |
| envs.number            | 238539492.0   | 7.32    | 7.31  | 0.19       | 0.22            |
| gc.heapSize            | 18928824320.0 | 5.58    | 5.58  | 0.09       | 0.09            |
| gc.totalBytes          | 40469879104.0 | 7.27    | 7.26  | 0.21       | 0.22            |
| list.bytes             | 778152264.0   | 5.29    | 5.29  | 0.08       | 0.08            |
| list.concats           | 17173345.0    | 4.77    | 4.77  | 0.0        | 0.0             |
| list.elements          | 97269033.0    | 5.29    | 5.29  | 0.08       | 0.08            |
| nrAvoided              | 275230098.0   | 7.21    | 7.19  | 0.15       | 0.15            |
| nrFunctionCalls        | 219458953.0   | 6.96    | 6.96  | 0.19       | 0.22            |
| nrLookups              | 113944117.0   | 8.49    | 8.43  | 0.37       | 0.37            |
| nrOpUpdateValuesCopied | 602605428.0   | 6.08    | 6.08  | 0.12       | 0.12            |
| nrOpUpdates            | 28310008.0    | 11.16   | 11.16 | 0.53       | 0.53            |
| nrPrimOpCalls          | 121898431.0   | 5.32    | 5.32  | 0.16       | 0.16            |
| nrThunks               | 337764428.0   | 8.45    | 8.41  | 0.28       | 0.3             |
| sets.bytes             | 13798853440.0 | 7.21    | 7.21  | 0.22       | 0.22            |
| sets.elements          | 809401006.0   | 6.88    | 6.88  | 0.19       | 0.19            |
| sets.number            | 53027334.0    | 12.23   | 12.23 | 0.63       | 0.63            |
| sizes.Attr             | 16.0          | 0.0     | 0.0   | 0.0        | 0.0             |
| sizes.Bindings         | 16.0          | 0.0     | 0.0   | 0.0        | 0.0             |
| sizes.Env              | 16.0          | 0.0     | 0.0   | 0.0        | 0.0             |
| sizes.Value            | 24.0          | 0.0     | 0.0   | 0.0        | 0.0             |
| symbols.bytes          | 2322871.0     | 0.03    | 0.03  | 0.0        | 0.0             |
| symbols.number         | 167259.0      | 0.04    | 0.04  | 0.0        | 0.0             |
| values.bytes           | 10519975920.0 | 7.86    | 7.83  | 0.26       | 0.28            |
| values.number          | 438332330.0   | 7.86    | 7.83  | 0.26       | 0.28            |
