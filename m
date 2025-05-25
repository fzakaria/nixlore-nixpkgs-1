From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trimmomatic: fix build by switching to JDK 21
Date: Sun, 25 May 2025 21:06:07 +0000
Message-ID: <410808.r2866943011@nixpkgs.nixlore.dev>
In-Reply-To: <410808@nixpkgs.nixlore.dev>
References: <410808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410808#pullrequestreview-2866943011
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for pinging me. The package seems to be functioning with the new java version. Here's what I did:

```
nix shell nixpkgs/1d9da023e6ddb5ee4ec7dd0e4632165b8c4bfa52#trimmomatic 

# get example data
wget -nc ftp://ftp.sra.ebi.ac.uk/vol1/fastq/ERR127/059/ERR12745959/ERR12745959.fastq.gz

# Run example command for single end sequences
trimmomatic SE -phred33 ERR12745959.fastq.gz ERR12745959_trimmed.fastq.gz ILLUMINACLIP:/nix/store/gw63pac0dd8kfimqjav3ipqp9ic42qz1-trimmomatic-0.39/share/trimmomatic/adapters/TruSeq3-SE.fa:2:30:10 LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:36

# output
trimmomaticSE: Started with arguments:
 -phred33 ERR12745959.fastq.gz ERR12745959_trimmed.fastq.gz ILLUMINACLIP:/nix/store/gw63pac0dd8kfimqjav3ipqp9ic42qz1-trimmomatic-0.39/share/trimmomatic/adapters/TruSeq3-SE.fa:2:30:10 LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:36
Automatically using 1 threads
Using Long Clipping Sequence: 'AGATCGGAAGAGCGTCGTGTAGGGAAAGAGTGTA'
Using Long Clipping Sequence: 'AGATCGGAAGAGCACACGTCTGAACTCCAGTCAC'
ILLUMINACLIP: Using 0 prefix pairs, 2 forward/reverse sequences, 0 forward only sequences, 0 reverse only sequences
Input Reads: 3568630 Surviving: 3465365 (97.11%) Dropped: 103265 (2.89%)
TrimmomaticSE: Completed successfully
```

I also checked, and the example file's reads were trimmed. I did not check correctness, but I think this should suffice for now.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
