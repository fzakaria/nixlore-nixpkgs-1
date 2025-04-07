From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Mon, 07 Apr 2025 14:44:03 +0000
Message-ID: <338231.c2783591835@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2783591835
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! We are now down to 2x in both time and space:

```console
[jkolb@nixos:~/eval-bomb]$ command time -v nix eval --no-eval-cache .#python
warning: Git tree '/home/jkolb/eval-bomb' is dirty
«derivation /nix/store/cgs8x9l56jz45l8zkccr02x9c4mzybqy-python3-3.12.9-env.drv»
	Command being timed: "nix eval --no-eval-cache .#python"
	User time (seconds): 0.99
	System time (seconds): 0.26
	Percent of CPU this job got: 71%
	Elapsed (wall clock) time (h:mm:ss or m:ss): 0:01.76
	Average shared text size (kbytes): 0
	Average unshared data size (kbytes): 0
	Average stack size (kbytes): 0
	Average total size (kbytes): 0
	Maximum resident set size (kbytes): 234860
	Average resident set size (kbytes): 0
	Major (requiring I/O) page faults: 0
	Minor (reclaiming a frame) page faults: 54147
	Voluntary context switches: 4418
	Involuntary context switches: 487
	Swaps: 0
	File system inputs: 0
	File system outputs: 0
	Socket messages sent: 0
	Socket messages received: 0
	Signals delivered: 0
	Page size (bytes): 4096
	Exit status: 0
```

```console
[jkolb@nixos:~/eval-bomb]$ command time -v nix eval --no-eval-cache .#pythonCross
warning: Git tree '/home/jkolb/eval-bomb' is dirty
«derivation /nix/store/v1ibdrg0fnh51pb9v8kcx6mcl4r8awci-python3-aarch64-unknown-linux-gnu-3.12.9-env.drv»
	Command being timed: "nix eval --no-eval-cache .#pythonCross"
	User time (seconds): 2.00
	System time (seconds): 0.41
	Percent of CPU this job got: 74%
	Elapsed (wall clock) time (h:mm:ss or m:ss): 0:03.24
	Average shared text size (kbytes): 0
	Average unshared data size (kbytes): 0
	Average stack size (kbytes): 0
	Average total size (kbytes): 0
	Maximum resident set size (kbytes): 488596
	Average resident set size (kbytes): 0
	Major (requiring I/O) page faults: 0
	Minor (reclaiming a frame) page faults: 117573
	Voluntary context switches: 6695
	Involuntary context switches: 1875
	Swaps: 0
	File system inputs: 0
	File system outputs: 0
	Socket messages sent: 0
	Socket messages received: 0
	Signals delivered: 0
	Page size (bytes): 4096
	Exit status: 0

```
