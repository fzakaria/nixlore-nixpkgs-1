From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Fri, 16 Feb 2024 02:12:00 +0000
Message-ID: <289108.c1947651543@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947651543
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Samasaur1 can you test whether ollama actually finds and uses the gpu for you? It should log whether it can from:
> 
> ```shell
> ollama serve
> ```

@abysssol this is what I see
```
$ ./result/bin/ollama serve
Couldn't find '/Users/sam/.ollama/id_ed25519'. Generating new private key.
Your new public key is:

ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ+Bumd2WyaExUzw8sU9UXP4S3AEJbDBcvOP2Gpo6mzG

time=2024-02-15T18:10:25.781-08:00 level=INFO source=images.go:863 msg="total blobs: 0"
time=2024-02-15T18:10:25.781-08:00 level=INFO source=images.go:870 msg="total unused blobs removed: 0"
time=2024-02-15T18:10:25.782-08:00 level=INFO source=routes.go:999 msg="Listening on 127.0.0.1:11434 (version 0.1.24)"
time=2024-02-15T18:10:25.782-08:00 level=INFO source=payload_common.go:106 msg="Extracting dynamic libraries..."
time=2024-02-15T18:10:25.805-08:00 level=INFO source=payload_common.go:145 msg="Dynamic LLM libraries [metal]"
[GIN] 2024/02/15 - 18:10:56 | 200 |     165.167µs |       127.0.0.1 | GET      "/"
[GIN] 2024/02/15 - 18:10:56 | 404 |         6.5µs |       127.0.0.1 | GET      "/favicon.ico"
```
