From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 13:21:49 +0000
Message-ID: <379093.c2630993721@nixpkgs.nixlore.dev>
In-Reply-To: <379093@nixpkgs.nixlore.dev>
References: <379093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093#issuecomment-2630993721
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the environment variable worked, but this now reveals another test failing :). Not NixOS specific.

```
go test -count=1 -run TestRegulatorEnterExit ./...
ok  	github.com/docker/distribution/registry/storage/driver/azure/v2	0.007s [no tests to run]
--- FAIL: TestRegulatorEnterExit (0.00s)
    regulator_test.go:67:
        	Error Trace:	/app/registry/storage/driver/base/regulator_test.go:67
        	Error:      	Not equal:
        	            	expected: int(500)
        	            	actual  : uint64(0x1f4)
        	Test:       	TestRegulatorEnterExit
        	Messages:   	r.available
FAIL
```


**Update**: Seems `r.available` is an uint64 of the value `500`. `require.Equal(t, limit, int(r.available), "r.available")` makes the test succeed, but that should be investigated for why exactly there is a type mismatch.
