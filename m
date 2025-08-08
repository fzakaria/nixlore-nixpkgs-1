From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocprofiler: Default rocprofiler always fails; hsa-amd-aqlprofile-bin should be incorporated
Date: Fri, 08 Aug 2025 14:58:48 +0000
Message-ID: <418825.c3168226486@nixpkgs.nixlore.dev>
In-Reply-To: <418825@nixpkgs.nixlore.dev>
References: <418825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418825#issuecomment-3168226486
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems likely we need to do some setup for HSA extensions so ROCR-Runtime can find aqlprofile as one:

https://github.com/ROCm/ROCR-Runtime/blob/ea0a3e8da4d0b7e18654f85a92b2428197683459/runtime/hsa-runtime/core/common/hsa_table_interface.cpp#L104-L109

There's a nearby ifdef in rocprofiler to skip the extension mechanism and load aqlprofile directly so that might be an alternative to figuring out how to get the HSA extension table working.

https://github.com/ROCm/rocprofiler/blob/60c17f9bc7c654946f15eb5a97ba4bb99d866679/src/util/hsa_rsrc_factory.cpp#L160-L166
