From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: init at v0.0.61
Date: Fri, 05 Apr 2024 14:12:34 +0000
Message-ID: <299859.c2039912663@nixpkgs.nixlore.dev>
In-Reply-To: <299859@nixpkgs.nixlore.dev>
References: <299859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299859#issuecomment-2039912663
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require the project's `.git`:

```
Running phase: checkPhase
ok      github.com/pb33f/openapi-changes/builder        0.043s
--- FAIL: TestCheckLocalRepoAvailable (0.00s)
    read_local_test.go:15: 
                Error Trace:    /build/source/git/read_local_test.go:15
                Error:          Should be true
                Test:           TestCheckLocalRepoAvailable
--- FAIL: TestGetTopLevel (0.01s)
    read_local_test.go:87: 
                Error Trace:    /build/source/git/read_local_test.go:87
                Error:          Received unexpected error:
                                exit status 128
                Test:           TestGetTopLevel
    read_local_test.go:88: 
                Error Trace:    /build/source/git/read_local_test.go:88
                Error:          Should NOT be empty, but was 
                Test:           TestGetTopLevel
```
The tests assert that the application can create a report of changes made to a git repository and for that the project's own repository is used.
