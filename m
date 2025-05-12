From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 03:27:29 +0000
Message-ID: <406306.c2870684900@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2870684900
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this happens, already running a branch against *master* in anticipation of 25.05, [my own Hydra reported a failure too](https://hydra.cloud.bsocat.net/build/307428/nixlog/49).
There are a few changes in the [respective diff causing the failure](https://hydra.cloud.bsocat.net/api/scmdiff?uri=https%3A%2F%2Fgit.shell.bsocat.net%2Fnixpkgs&branch=&type=git&rev2=d89fc19e405cb2d55ce7cc114356846a0ee5e956&rev1=dda3dcd3fe03e991015e9a74b22d35950f264a54) but given the below error I think e59c1b4f9d7fdd6f01b22f4eca9d504e9eb2998f is the most promising one as [the ceph derivation includes arrow](https://github.com/NixOS/nixpkgs/blob/56ad754f5ba91a6f06fce0553fe3b2be7a178204/pkgs/tools/filesystems/ceph/default.nix#L28).

first compile error
```text
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h: In member function 'virtual std::unique_ptr<parquet::PageReader> parquet::ceph::SerializedRowGroup::GetColumnPageReader(int)':
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h:995:50: error: could not convert 'meta_decryptor' from 'std::shared_ptr<parquet::Decryptor>' to 'std::function<std::unique_ptr<parquet::Decryptor>()>'
  995 |                         static_cast<int16_t>(i), meta_decryptor, data_decryptor);
      |                                                  ^~~~~~~~~~~~~~
      |                                                  |
      |                                                  std::shared_ptr<parquet::Decryptor>
/build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h:1013:48: error: could not convert 'meta_decryptor' from 'std::shared_ptr<parquet::Decryptor>' to 'std::function<std::unique_ptr<parquet::Decryptor>()>'
 1013 |                       static_cast<int16_t>(i), meta_decryptor, data_decryptor);
      |                                                ^~~~~~~~~~~~~~
      |                                                |
      |                                                std::shared_ptr<parquet::Decryptor>
```
I could run a bisect (given my local node has seen a CPU and memory upgrade the day before yesterday, what timing) in case this isn't the commit, but given the power consumption I'd rather wait until that one commit is verified to not be the issue ^^

For now I'll leave it at that, but I'll check back on this tomorrow (though I have a feeling @nh2 will beat me to it).
