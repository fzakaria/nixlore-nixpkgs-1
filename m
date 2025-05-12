From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 14:33:16 +0000
Message-ID: <406306.c2872825932@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2872825932
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local build process is running, 56 cores are crunching in tmpfs, so it should be done in a few minutes.
The error happened at around 82% which is uncomfortably late though.
At the same time my comparatively weak [Hydra is also chipping away](https://hydra.cloud.bsocat.net/build/307572/nixlog/2) at the compile process.
The latter is using the downloaded and added-to-nixpkgs patch (since the upstream one isn't yet merged).

If everything goes well I'm going to open a PR with the [vendored patch](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/ceph-0001-compatibility-patch-for-arrow-cpp-v20.patch?id=7d7ad3a3f1220a7bc4b9871c99edda18e73efabd).
Alternatively we could wait until upstream merges the patch so we can dispense with the vendoring, but we're three days from 25.05 branch-off, so I'd prefer merging this sooner rather than later (if nobody vetos that of course).

---

Update: Seems there is still an issue; looks like something triggers the [wrong branch of an ifdef](https://github.com/ceph/s3select/blob/8da50fe3138e72831efd935d0d41c329974ce760/include/s3select_parquet_intrf.h#L1301) to be taken resulting in:
```text
ceph> /build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h: In member function 'void parquet::ceph::SerializedFile::ParseMetaDataOfEncryptedFileWithEncryptedFooter(const std::shared_ptr<arrow::Buffer>&, int64_t)':
ceph> /build/ceph-19.2.2/src/s3select/include/s3select_parquet_intrf.h:1278:68: error: cannot convert 'std::shared_ptr<parquet::InternalFileDecryptor>' to 'const parquet::ReaderProperties&'
ceph>  1278 |         FileMetaData::Make(metadata_buffer->data(), &metadata_len, file_decryptor_);
ceph>       |                                                                    ^~~~~~~~~~~~~~~
```
