From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ollama core dumps when attempting to run a model
Date: Thu, 04 Jan 2024 18:52:40 +0000
Message-ID: <278749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278749
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The ollama package core dumps when attempting when attemtping to runa model.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ollama with `services.ollama.enable = true;`
2. Pull a model with `ollama pull mistral`
3. Run a model with `ollama run mistral`

Outputs:
```
Error: llama runner process has terminated
```
journalctl -u ollama
```
Jan 04 13:28:45 t5610 ollama[1530]: [GIN] 2024/01/04 - 13:28:45 | 500 |  973.680656ms |       127.0.0.1 | POST     "/api/generate"
Jan 04 13:39:21 t5610 ollama[1530]: [GIN] 2024/01/04 - 13:39:21 | 200 |      32.618µs |       127.0.0.1 | HEAD     "/"
Jan 04 13:39:21 t5610 ollama[1530]: [GIN] 2024/01/04 - 13:39:21 | 200 |     616.537µs |       127.0.0.1 | POST     "/api/show"
Jan 04 13:39:21 t5610 ollama[1530]: [GIN] 2024/01/04 - 13:39:21 | 200 |     589.018µs |       127.0.0.1 | POST     "/api/show"
Jan 04 13:39:21 t5610 ollama[1530]: 2024/01/04 13:39:21 llama.go:435: starting llama runner
Jan 04 13:39:21 t5610 ollama[1530]: 2024/01/04 13:39:21 llama.go:493: waiting for llama runner to start responding
Jan 04 13:39:21 t5610 ollama[9177]: {"timestamp":1704393561,"level":"WARNING","function":"server_params_parse","line":2204,"message":"Not compiled with GPU offload support, --n-gpu-layers o>
Jan 04 13:39:21 t5610 ollama[1530]: 2024/01/04 13:39:21 llama.go:450: signal: illegal instruction (core dumped)
Jan 04 13:39:21 t5610 ollama[1530]: 2024/01/04 13:39:21 llama.go:458: error starting llama runner: llama runner process has terminated
Jan 04 13:39:21 t5610 ollama[1530]: 2024/01/04 13:39:21 llama.go:524: llama runner stopped successfully
Jan 04 13:39:22 t5610 ollama[1530]: [GIN] 2024/01/04 - 13:39:21 | 500 |  477.881957ms |       127.0.0.1 | POST     "/api/generate"
```


### Expected behavior
With `ollama run mistral` awaite the user to prompt the model with input.

### Additional context

In the tarball there is `llm/llama.go`, which has:
```go
	numGPU := NumGPU(numLayers, fileInfo.Size(), opts)
	params := []string{
		"--model", model,
		"--ctx-size", fmt.Sprintf("%d", opts.NumCtx),
		"--batch-size", fmt.Sprintf("%d", opts.NumBatch),
		"--n-gpu-layers", fmt.Sprintf("%d", numGPU),
		"--embedding",
	}
```

### Notify maintainers
@dit7ya
@elohmeier

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre564573.d44d59d2b5bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-unstable, nixpkgs, sops-nix"`
 - channels(nebu): `"nixos-unstable"`
 - nixpkgs: `/nix/store/7b7m3p9gc9da6cd7wgyabs3wg1832j0v-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278749
