From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 06 Jun 2025 15:31:35 +0000
Message-ID: <391544.rc2132411969@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2118091782@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2118091782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2132411969
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1130,7 +1131,14 @@ let
> [...]
>      mergedValue =
>        if isDefined then
> -        if all (def: type.check def.value) defsFinal then
> +        if type.merge ? v2 then
> +          # check and merge share the same closure
> +          # .headError is either non-present null or an error describing string
> +          if checkedAndMerged.headError or null != null then
> +            throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError}"

I think the more important question is if we want `headError.message` or just a plain `string`
Additional attribute set would add a bit of performance cost again?
cc @infinisil do you have an opinion about this ? 

I did run a performance comparison, this actually improves the performance i think:

| Key | Before | After | Δ Abs | Δ % |
|-----|--------|-------|-------|------|
| cpuTime | 2.293886 | 2.914898 | 0.621012 | 27.072487% |
| envs.bytes | 103090104 | 102970328 | -119776 | -0.116186% |
| envs.elements | 7388178 | 7379555 | -8623 | -0.116713% |
| envs.number | 5498085 | 5491736 | -6349 | -0.115477% |
| gc.cycles | 3 | 3 | 0 | 0.000000% |
| gc.heapSize | 520548352 | 520548352 | 0 | 0.000000% |
| gc.totalBytes | 763449120 | 762810848 | -638272 | -0.083604% |
| list.bytes | 13085176 | 13067080 | -18096 | -0.138294% |
| list.concats | 163656 | 163424 | -232 | -0.141761% |
| list.elements | 1635647 | 1633385 | -2262 | -0.138294% |
| nrAvoided | 5503235 | 5493021 | -10214 | -0.185600% |
| nrExprs | 1389981 | 1389982 | 1 | 0.000072% |
| nrFunctionCalls | 4836365 | 4831340 | -5025 | -0.103900% |
| nrLookups | 2855606 | 2853146 | -2460 | -0.086146% |
| nrOpUpdateValuesCopied | 10638789 | 10638789 | 0 | 0.000000% |
| nrOpUpdates | 328043 | 328043 | 0 | 0.000000% |
| nrPrimOpCalls | 2231322 | 2224533 | -6789 | -0.304259% |
| nrThunks | 6460406 | 6452566 | -7840 | -0.121355% |
| sets.bytes | 269077808 | 269059248 | -18560 | -0.006898% |
| sets.elements | 15501290 | 15500355 | -935 | -0.006032% |
| sets.number | 1316073 | 1315848 | -225 | -0.017096% |
| sizes.Attr | 16 | 16 | 0 | 0.000000% |
| sizes.Bindings | 16 | 16 | 0 | 0.000000% |
| sizes.Env | 8 | 8 | 0 | 0.000000% |
| sizes.Value | 24 | 24 | 0 | 0.000000% |
| symbols.bytes | 1020031 | 1020031 | 0 | 0.000000% |
| symbols.number | 84372 | 84372 | 0 | 0.000000% |
| time.cpu | 2.293886 | 2.914898 | 0.621012 | 27.072487% |
| time.gc | 0.486000 | 0.759000 | 0.273000 | 56.172840% |
| time.gcFraction | 0.211868 | 0.260386 | 0.048519 | 22.900593% |
| values.bytes | 252555624 | 252297720 | -257904 | -0.102118% |
| values.number | 10523151 | 10512405 | -10746 | -0.102118% |
