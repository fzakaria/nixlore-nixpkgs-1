From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama-rocm: Ollama-rocm 0.5.4 is broken (at least for me on RX 7900 XTX), while 0.5.1 still works
Date: Mon, 20 Jan 2025 19:02:43 +0000
Message-ID: <375359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375359
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The ollama 0.5.4 from unstable is currently broken from be7b92e97dac09dc9c8910b82e723bf1690c6aa3, while 0.5.1 still works (01cda5c4b62d9e1f3a12a00e2df33d7b99823a82).

I strongly suspect that this commit broke it: be7b92e97dac09dc9c8910b82e723bf1690c6aa3 (0.5.1 -> 0.5.4 bump), as it contains changes beyond simple version bump. And this revision is broken.

In particular, `ollama ps` show that it is 100% loaded to GPU:

```
$ ollama ps
NAME             ID              SIZE     PROCESSOR    UNTIL              
phi4:14b-q8_0    310d366232f4    19 GB    100% GPU     4 minutes from now  
```

But `nvtop` shows that video memory usage is low.

![Image](https://github.com/user-attachments/assets/c7396f67-b2a8-4418-80db-fa9234c43c74)

Because inference is being done on my CPU:

![Image](https://github.com/user-attachments/assets/b0ba3e83-272a-405b-a8fc-569e936b1275)

### Steps to reproduce

Just install ollama from the latest unstable (e.g. 5df43628fdf08d642be8ba5b3625a6c70731c19c) ant try to use ollama with any model. GPU will not be used.

### Expected behaviour

Inference is running on GPU, just like for older versions of the package

### Screenshots

_No response_

### Relevant log output

No runners beyond CPU are detected for 0.5.4.

```console

січ 20 20:51:24 nucebox ollama[103167]: time=2025-01-20T20:51:24.164+02:00 level=INFO source=images.go:764 msg="total unused blobs removed: 0"
січ 20 20:51:24 nucebox ollama[103167]: time=2025-01-20T20:51:24.165+02:00 level=INFO source=routes.go:1310 msg="Listening on 127.0.0.1:11434 (version 0.5.4)"
січ 20 20:51:24 nucebox ollama[103167]: time=2025-01-20T20:51:24.165+02:00 level=INFO source=routes.go:1339 msg="Dynamic LLM libraries" runners=[cpu]

```

For 0.5.1 everything is fine:

```
січ 20 21:05:34 nucebox ollama[108779]: time=2025-01-20T21:05:34.428+02:00 level=INFO source=routes.go:1246 msg="Listening on 127.0.0.1:11434 (version 0.5.1)"
січ 20 21:05:34 nucebox ollama[108779]: time=2025-01-20T21:05:34.429+02:00 level=INFO source=common.go:135 msg="extracting embedded files" dir=/tmp/ollama2988464704/runners
січ 20 21:05:34 nucebox ollama[108779]: time=2025-01-20T21:05:34.545+02:00 level=INFO source=common.go:49 msg="Dynamic LLM libraries" runners="[cpu cpu_avx cpu_avx2 rocm]"

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 24.11 (Vicuna), 24.11.20250119.107d5ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/sbnwhhx7zjp45n53bkmnj4whg79aw8pq-source`

```

### Notify maintainers


@abysssol
@dit7ya
@elohmeier
@RoyDubnium 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375359
