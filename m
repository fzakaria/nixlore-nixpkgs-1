From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsr: init at 0.2.0; maintainers: add ddogfoodd
Date: Thu, 15 May 2025 14:56:06 +0000
Message-ID: <405312.c2884138142@nixpkgs.nixlore.dev>
In-Reply-To: <405312@nixpkgs.nixlore.dev>
References: <405312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405312#issuecomment-2884138142
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those interested here is an example poop of `ls` vs `eza` vs `lsr`:
```
[nix-shell:~]$ poop /nix/store/0izh74mf8x8avcfv8nf0ij8hyr084rsb-system-path/bin/ls eza lsr
Benchmark 1 (1285 runs): /nix/store/0izh74mf8x8avcfv8nf0ij8hyr084rsb-system-path/bin/ls
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          3.81ms ±  438us    2.47ms … 7.20ms         42 ( 3%)        0%
  peak_rss           4.70MB ± 64.6KB    4.48MB … 4.78MB          9 ( 1%)        0%
  cpu_cycles          351K  ±  451K        0   … 1.35M           0 ( 0%)        0%
  instructions        487K  ±  657K        0   … 1.72M           0 ( 0%)        0%
  cache_references   8.52K  ± 10.4K        0   … 26.9K           0 ( 0%)        0%
  cache_misses       1.40K  ± 2.53K        0   … 16.9K          95 ( 7%)        0%
  branch_misses      3.31K  ± 4.32K        0   … 12.4K           0 ( 0%)        0%
Benchmark 2 (1463 runs): eza
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          3.36ms ±  351us    2.10ms … 4.37ms         66 ( 5%)        ⚡- 11.9% ±  0.8%
  peak_rss           3.74MB ±  106KB    3.35MB … 3.94MB         37 ( 3%)        ⚡- 20.5% ±  0.1%
  cpu_cycles          239K  ±  353K        0   … 1.07M           0 ( 0%)        ⚡- 31.8% ±  8.6%
  instructions        327K  ±  472K        0   … 1.22M           0 ( 0%)        ⚡- 32.7% ±  8.7%
  cache_references   4.31K  ± 6.17K        0   … 17.9K           0 ( 0%)        ⚡- 49.5% ±  7.4%
  cache_misses        789   ± 1.73K        0   … 10.5K         176 (12%)        ⚡- 43.5% ± 11.5%
  branch_misses      2.81K  ± 4.08K        0   … 11.7K           0 ( 0%)        ⚡- 15.1% ±  9.5%
Benchmark 3 (3352 runs): lsr
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          1.44ms ±  175us     897us … 6.53ms         95 ( 3%)        ⚡- 62.4% ±  0.5%
  peak_rss           1.02MB ± 17.4KB     782KB … 1.02MB         72 ( 2%)        ⚡- 78.3% ±  0.1%
  cpu_cycles         7.50K  ± 16.9K        0   … 74.2K         626 (19%)        ⚡- 97.9% ±  4.4%
  instructions       4.88K  ± 11.0K        0   … 32.6K         626 (19%)        ⚡- 99.0% ±  4.6%
  cache_references    198   ±  429         0   … 1.84K         626 (19%)        ⚡- 97.7% ±  4.1%
  cache_misses       17.9   ± 61.6         0   …  598          620 (18%)        ⚡- 98.7% ±  6.1%
  branch_misses      51.8   ±  118         0   …  383          626 (19%)        ⚡- 98.4% ±  4.4%
```
