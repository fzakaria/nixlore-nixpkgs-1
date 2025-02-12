From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: NixOS-only high detector CPU usage when Coral is present
Date: Wed, 12 Feb 2025 08:25:01 +0000
Message-ID: <381280.c2652972012@nixpkgs.nixlore.dev>
In-Reply-To: <381280@nixpkgs.nixlore.dev>
References: <381280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381280#issuecomment-2652972012
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `fp`, this may be a bit more interesting (zoomed in python part)

```
sudo timeout 10s perf record --call-graph fp -g -o ~/perf.data -p 2322789 -t 2322789 -t 2322790 -t 2322791 -t 2322793 -t 2322794 -t 2322795 -t 2322796 -t 2322797 -t 2323094 -t 2323106 -t 2323107 -t 2323108 -t 2323109 -t 2323110 -t 2323111 -t 2323112 -t 2323113 -t 2323114 -t 2323115 -t 2323116 -t 2323117 -t 2323118 -t 2323119
```

![Image](https://github.com/user-attachments/assets/d97e10c3-a089-41fb-a29c-6e11e3d5c5bf)

![Image](https://github.com/user-attachments/assets/2512a002-3531-4fd3-b980-97dbe727e80c)

[flamegraph-allthreads-fp.svg.txt](https://github.com/user-attachments/files/18764505/flamegraph-allthreads-fp.svg.txt)
