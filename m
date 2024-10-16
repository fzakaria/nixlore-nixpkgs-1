From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Wed, 16 Oct 2024 19:46:40 +0000
Message-ID: <349050.c2417799267@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2417799267
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to add a test that checks whether the related python packages have the same version as grpc. The test will fail with an error message, if any version doesn't match

```
error: builder for '/nix/store/qcwpwsk0arvszv23b9yg72b5kzv7gil8-check-grpc-versions.drv' failed with exit code 1;
       last 2 log lines:
       > Version of package python3.12-grpcio-1.64.1 does not match this grpc version (1.66.1)
       > Please ensure that all related packages have the same version
       For full logs, run 'nix log /nix/store/qcwpwsk0arvszv23b9yg72b5kzv7gil8-check-grpc-versions.drv'.
```

The test will obviously fail currently, but should pass once all packages have the same version and will help to prevent incompatibilities in the future. I don't feel to good about merging a failing test but I think it makes sense in this context. Let me know if you have concerns.
