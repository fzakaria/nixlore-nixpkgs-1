From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: support structuredAttrs in setup hooks (part 2)
Date: Wed, 28 Aug 2024 07:37:23 +0000
Message-ID: <335666.c2314553777@nixpkgs.nixlore.dev>
In-Reply-To: <335666@nixpkgs.nixlore.dev>
References: <335666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335666#issuecomment-2314553777
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Yes, that's on purpose to not introduce a breaking change.

Perhaps a check for `[[ -z ${nameref[@]:+x} ]]` is more clear then, I usually expect `${var[@]}` to expand to multiple words (which I don’t think is the case here).

```console
$ bash -e -u -c 'declare -a arr=(); echo "${arr[@]:+x}"'

$ bash -e -u -c 'declare -a arr=(""); echo "${arr[@]:+x}"'

$ bash -e -u -c 'declare -a arr=("" ""); echo "${arr[@]:+x}"'
x
$ bash -e -u -c 'declare -a arr=("" "brr"); echo "${arr[@]:+x}"'
x
$ bash -e -u -c 'declare -a arr=("brr"); echo "${arr[@]:+x}"'
x
$ bash -e -u -c 's=; echo "${s[@]:+x}"'

$ bash -e -u -c 's=brr; echo "${s[@]:+x}"'
x
```
