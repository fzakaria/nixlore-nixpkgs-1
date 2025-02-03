From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-container-registry: Add workaround for failing upstream tests
Date: Mon, 03 Feb 2025 12:54:55 +0000
Message-ID: <379093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379093
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running 

```
export AZURE_DRIVER_VERSION=azure_v2
go test -count 1 -run TestAzureDriver_parseParameters_Bool ./...
```

fixes https://github.com/NixOS/nixpkgs/issues/379071

reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L164 hopefully sets that variable also during `go test`

Upstream issues:

* https://gitlab.com/gitlab-org/container-registry/-/issues/1494
* https://gitlab.com/gitlab-org/container-registry/-/issues/1495
* https://gitlab.com/gitlab-org/container-registry/-/issues/1496

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379093
base-commit: 9bf07ed78977679764b3c9d924520f61a08a57e1
