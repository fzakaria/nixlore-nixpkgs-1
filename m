From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Tue, 11 Jun 2024 09:21:51 +0000
Message-ID: <319008.c2160221060@nixpkgs.nixlore.dev>
In-Reply-To: <319008@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#issuecomment-2160221060
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error[E0308]: mismatched types
   --> mistralrs-core/src/vision_models/phi3.rs:704:31
    |
704 | ...                   &[p_0..p_0 + 1, p_1..p_1 + cnt, 0..img_set_tensor.dims()[2]],
    |                         ^^^^^^^^^^^^ expected `&dyn RangeBound`, found `Range<usize>`
    |
    = note: expected reference `&dyn candle_core::tensor_indexing::RangeBound`
                  found struct `std::ops::Range<usize>`
help: consider borrowing here
    |
704 |                             &[&(p_0..p_0 + 1), p_1..p_1 + cnt, 0..img_set_tensor.dims()[2]],
    |                               ++            +

error[E0308]: mismatched types
   --> mistralrs-core/src/vision_models/phi3.rs:725:31
    |
725 | ...                   &[p_0..p_0 + 1, p_1..p_1 + cnt, 0..img_set_tensor.dims()[2]],
    |                         ^^^^^^^^^^^^ expected `&dyn RangeBound`, found `Range<usize>`
    |
    = note: expected reference `&dyn candle_core::tensor_indexing::RangeBound`
                  found struct `std::ops::Range<usize>`
help: consider borrowing here
    |
725 |                             &[&(p_0..p_0 + 1), p_1..p_1 + cnt, 0..img_set_tensor.dims()[2]],
    |                               ++            +

For more information about this error, try `rustc --explain E0308`.
error: could not compile `mistralrs-core` (lib) due to 2 previous errors
