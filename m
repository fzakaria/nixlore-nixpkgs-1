From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:56:36 +0000
Message-ID: <402086.c2835156489@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835156489
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> > Task :pkl-core:test
> Picked up JAVA_TOOL_OPTIONS: -Dfile.encoding=utf-8
> 
> api > releaseModule.pkl FAILED
>     Changed content at line 11:
>     expecting:
>       ["    true"]
>     but was:
>       ["    false"]
>         at app//org.pkl.commons.test.SnippetOutcome.failWithDiff(FileTestUtils.kt:120)
>         at app//org.pkl.commons.test.SnippetOutcome.check(FileTestUtils.kt:107)
>         at app//org.pkl.commons.test.InputOutputTestEngine$InputFileNode.execute(InputOutputTestEngine.kt:170)
>         at app//org.pkl.commons.test.InputOutputTestEngine$InputFileNode.execute(InputOutputTestEngine.kt:152)
> ```

This one fails because here: https://github.com/NixOS/nixpkgs/pull/402086/files#diff-e33f79a701d6de3cda5cd3b7400a7c43d52245990fe6b9bae35ad51c3bddc0caR50

`commitId` was set to the version and hence does not match the regex `[0-9a-f]{7,40}` specified [here](https://github.com/apple/pkl/blob/main/pkl-core/src/test/files/LanguageSnippetTests/input/api/releaseModule.pkl).
