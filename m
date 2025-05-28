From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Wed, 28 May 2025 06:20:23 +0000
Message-ID: <411465.c2915110126@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2915110126
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I agree, and I think we'd only have to [patch this line](https://github.com/readest/readest/commit/68c3c45da37d3d31e05bfe37613235d6b86977cd#diff-1eddf341eaa6329a617ca3cba384ffacb59619a153c02a95bab0c19fd070b6c2R44) to `false`.
> 
> Thanks, will do that later. I just create a `.patch` file in the same directory and add it to `patches`, right?

Yes, you could do that, but we're already patching the same file in `postPatch` to disable the update, so you could just add the line for the telemetry:

```sh
    substituteInPlace src/services/constants.ts \
      --replace-fail "autoCheckUpdates: true" "autoCheckUpdates: false" \
      --replace-fail "telemetryEnabled: true" "telemetryEnabled: false"
```

> Another question:
> The patch will be applied as a PR merge would? Or do I need to update the patch whenever a line number in the patched src file moves up/down?

I don't think this would happen for the entire file, but if something is changed in the `telemetryEnabled` line or the ones surrounding it then a conflict would arise and you'd indeed need to update the patch.

For simple changes like this I personally just use `substituteInPlace` and move on to `patches` as complexity rises. But this can also depend on the situation as well.
