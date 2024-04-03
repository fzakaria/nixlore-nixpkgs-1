From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 10:48:20 +0000
Message-ID: <299589.c2034231659@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2034231659
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a bit of an overview of what's in that file:

```
$ bloaty /nix/store/sfybgqj64vhgp386fd3xw0fkjx0wvzwf-composable_kernel-6.0.2/lib/libdevice_operations.a
    FILE SIZE        VM SIZE    
 --------------  -------------- 
  75.4%  2.78Gi  93.7%  2.78Gi    .hip_fatbin
   8.1%   307Mi   0.0%       0    .strtab
   5.9%   221Mi   0.0%       0    [AR Symbol Table]
   5.8%   219Mi   4.7%   142Mi    [954581 Others]
   2.4%  90.7Mi   0.0%       0    [ELF Section Headers]
   0.8%  29.9Mi   1.0%  29.9Mi    .rodata.str1.1
   0.6%  23.6Mi   0.0%       0    .symtab
   0.4%  13.6Mi   0.4%  13.6Mi    .eh_frame
   0.2%  8.49Mi   0.0%       0    .rela.eh_frame
   0.1%  5.64Mi   0.0%       0    .group
   0.1%  3.86Mi   0.1%  3.86Mi    .text
   0.1%  2.97Mi   0.0%       0    .rela.text
   0.0%   877Ki   0.0%       0    [Unmapped]
   0.0%   688Ki   0.0%       0    .rela.text._ZN2ck15get_device_nameB5cxx11Ev
   0.0%   522Ki   0.0%   522Ki    .text._ZN2ck15get_device_nameB5cxx11Ev
   0.0%   361Ki   0.0%       0    .llvm_addrsig
   0.0%   310Ki   0.0%       0    .rela.text._Z15hip_check_error10hipError_t
   0.0%   165Ki   0.0%       0    .rela.text._ZNK2ck16tensor_operation6device12BaseOperator17GetTypeIdHashCodeB5cxx11Ev
   0.0%   160Ki   0.0%   160Ki    .text._Z15hip_check_error10hipError_t
   0.0%   153Ki   0.0%   153Ki    .text._ZNK2ck16tensor_operation6device12BaseOperator17GetTypeIdHashCodeB5cxx11Ev
   0.0%   105Ki   0.0%       0    .rela.data.rel.ro
 100.0%  3.69Gi 100.0%  2.97Gi    TOTAL
```

`.hip_fatbin` contains the GPU specific code and this is what `clang-offload-bundler` will be able to compress in the future.
