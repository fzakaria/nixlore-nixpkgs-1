From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime-cli: 1.102.3 -> 1.112.1
Date: Fri, 07 Feb 2025 18:59:00 +0000
Message-ID: <378664.c2643749893@nixpkgs.nixlore.dev>
In-Reply-To: <378664@nixpkgs.nixlore.dev>
References: <378664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378664#issuecomment-2643749893
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a failing test on darwin after this one:
> 
> ```
> error: builder for '/nix/store/g0v46l4vh3gjb6li3jzw1km05fqa4fsq-wakatime-cli-1.112.1.drv' failed with exit code 1;
>        last 25 log lines:
> > ok        github.com/wakatime/wakatime-cli/cmd/configwrite        0.211s
> > ok      github.com/wakatime/wakatime-cli/cmd/fileexperts        0.301s
> > ok      github.com/wakatime/wakatime-cli/cmd/heartbeat  0.782s
> > ok      github.com/wakatime/wakatime-cli/cmd/logfile    0.200s
> > ok      github.com/wakatime/wakatime-cli/cmd/offline    0.418s
> > ok      github.com/wakatime/wakatime-cli/cmd/offlinecount       0.258s
> > ok      github.com/wakatime/wakatime-cli/cmd/offlineprint       0.237s
> > ok      github.com/wakatime/wakatime-cli/cmd/offlinesync        0.755s
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:1215","func":"github.com/wakatime/wakatime-cli/cmd/params.parseBoolOrRegexList","message":"failed to compile regex pattern \"(?i)[\", it will be ignored","version":"1.112.1","os/arch":"unset/unset"}
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:1215","func":"github.com/wakatime/wakatime-cli/cmd/params.parseBoolOrRegexList","message":"failed to compile regex pattern \"(?i)[\", it will be ignored","version":"1.112.1","os/arch":"unset/unset"}
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:688","func":"github.com/wakatime/wakatime-cli/cmd/params.LoadOfflineParams","message":"argument --heartbeat-rate-limit-seconds must be zero or a positive integer number, got -1","version":"1.112.1","os/arch":"unset/unset"}
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:710","func":"github.com/wakatime/wakatime-cli/cmd/params.LoadOfflineParams","message":"failed to parse heartbeats_last_sent_at: parsing time \"2021-08-30\" as \"2006-01-02T15:04:05Z07:00\": cannot parse \"\" as \"T\"","version":"1.112.1","os/arch":"unset/unset"}
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:699","func":"github.com/wakatime/wakatime-cli/cmd/params.LoadOfflineParams","message":"argument --sync-offline-activity must be zero or a positive integer number, got -1","version":"1.112.1","os/arch":"unset/unset"}
> > printf: warning: ignoring excess arguments, starting with '>&2'
> > --- FAIL: TestLoadParams_APIKey_FromVault_Err_Darwin (0.01s)
> >     params_test.go:2308:
> >               Error Trace:    /private/tmp/nix-build-wakatime-cli-1.112.1.drv-0/source/cmd/params/params_test.go:2308
> >                Error:          Error message not equal:
> >                               expected: "failed to read api key from vault: exit status 1"
> >                           actual  : "invalid api key format"
> >             Test:           TestLoadParams_APIKey_FromVault_Err_Darwin
> > {"level":"warn","now":"2025-02-07T18:46:12Z","caller":"params/params.go:236","func":"github.com/wakatime/wakatime-cli/cmd/params.LoadAPIParams","message":"failed to parse backoff_at: parsing time \"2021-08-30\" as \"2006-01-02T15:04:05Z07:00\": cannot parse \"\" as \"T\"","version":"1.112.1","os/arch":"unset/unset"}
> > FAIL
> > FAIL   github.com/wakatime/wakatime-cli/cmd/params     0.306s
> ```

I also seem to get this error. 😅
