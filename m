From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages_12_6: 12.6.0 -> 12.6.3
Date: Mon, 24 Feb 2025 18:51:01 +0000
Message-ID: <384834.patch.db356ba0294e@nixpkgs.nixlore.dev>
In-Reply-To: <384834@nixpkgs.nixlore.dev>
References: <384834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384834/commits/db356ba0294e3c5e6b5a52257fa8d47e6ef87318
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/extension.nix           |    2 +-
 .../cuda/manifests/feature_12.6.0.json        | 1386 -----------------
 .../cuda/manifests/feature_12.6.3.json        | 1386 +++++++++++++++++
 .../cuda/manifests/redistrib_12.6.0.json      | 1037 ------------
 .../cuda/manifests/redistrib_12.6.3.json      | 1037 ++++++++++++
 .../cuda-modules/cudatoolkit/releases.nix     |    6 +-
 6 files changed, 2427 insertions(+), 2427 deletions(-)
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.6.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/feature_12.6.3.json
 delete mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.0.json
 create mode 100644 pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.3.json

diff --git a/pkgs/development/cuda-modules/cuda/extension.nix b/pkgs/development/cuda-modules/cuda/extension.nix
index dd60c938da6c..3e023afbd20a 100644
--- a/pkgs/development/cuda-modules/cuda/extension.nix
+++ b/pkgs/development/cuda-modules/cuda/extension.nix
@@ -18,7 +18,7 @@ let
     "12.3" = "12.3.2";
     "12.4" = "12.4.0";
     "12.5" = "12.5.1";
-    "12.6" = "12.6.0";
+    "12.6" = "12.6.3";
     "12.8" = "12.8.0";
   };
 
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.0.json
deleted file mode 100644
index 7ee3951de1d6..000000000000
--- a/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.0.json
+++ /dev/null
@@ -1,1386 +0,0 @@
-{
-  "cuda_cccl": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_compat": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_cudart": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_cuobjdump": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_cupti": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": true,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": true,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": true,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": true,
-        "static": false
-      }
-    }
-  },
-  "cuda_cuxxfilt": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_demo_suite": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_documentation": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_gdb": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nsight": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvcc": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvdisasm": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvml_dev": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvprof": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvprune": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvrtc": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvtx": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_nvvp": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_opencl": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_profiler_api": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "cuda_sanitizer_api": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "fabricmanager": {
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "imex": {
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcublas": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcudla": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcufft": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcufile": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    }
-  },
-  "libcurand": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcusolver": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libcusparse": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnpp": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnvfatbin": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnvidia_nscq": {
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnvjitlink": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnvjpeg": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": true,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": true
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": true,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "libnvsdm": {
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "nsight_compute": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "nsight_systems": {
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "nsight_vse": {
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "nvidia_driver": {
-    "linux-sbsa": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": true,
-        "dev": false,
-        "doc": false,
-        "lib": true,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "nvidia_fs": {
-    "linux-aarch64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-sbsa": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    },
-    "linux-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  },
-  "visual_studio_integration": {
-    "windows-x86_64": {
-      "outputs": {
-        "bin": false,
-        "dev": false,
-        "doc": false,
-        "lib": false,
-        "sample": false,
-        "static": false
-      }
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.3.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.3.json
new file mode 100644
index 000000000000..7ee3951de1d6
--- /dev/null
+++ b/pkgs/development/cuda-modules/cuda/manifests/feature_12.6.3.json
@@ -0,0 +1,1386 @@
+{
+  "cuda_cccl": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_compat": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_cudart": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_cuobjdump": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_cupti": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": true,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": true,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": true,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": true,
+        "static": false
+      }
+    }
+  },
+  "cuda_cuxxfilt": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_demo_suite": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_documentation": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_gdb": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nsight": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvcc": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvdisasm": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvml_dev": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvprof": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvprune": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvrtc": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvtx": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_nvvp": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_opencl": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_profiler_api": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "cuda_sanitizer_api": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "fabricmanager": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "imex": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcublas": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcudla": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcufft": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcufile": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    }
+  },
+  "libcurand": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcusolver": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libcusparse": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnpp": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnvfatbin": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnvidia_nscq": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnvjitlink": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnvjpeg": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": true,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": true
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": true,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "libnvsdm": {
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "nsight_compute": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "nsight_systems": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "nsight_vse": {
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "nvidia_driver": {
+    "linux-sbsa": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": true,
+        "dev": false,
+        "doc": false,
+        "lib": true,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "nvidia_fs": {
+    "linux-aarch64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-sbsa": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    },
+    "linux-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  },
+  "visual_studio_integration": {
+    "windows-x86_64": {
+      "outputs": {
+        "bin": false,
+        "dev": false,
+        "doc": false,
+        "lib": false,
+        "sample": false,
+        "static": false
+      }
+    }
+  }
+}
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.0.json
deleted file mode 100644
index c7edda306125..000000000000
--- a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.0.json
+++ /dev/null
@@ -1,1037 +0,0 @@
-{
-  "release_date": "2024-08-01",
-  "release_label": "12.6.0",
-  "release_product": "cuda",
-  "cuda_cccl": {
-    "name": "CXX Core Compute Libraries",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_cccl/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_cccl/linux-x86_64/cuda_cccl-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "478adda30882b8fbff54d7da109708be5e6a988eafb18d9397868f8d6633981f",
-      "md5": "0aa87816194845693c6892628387a616",
-      "size": "932208"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_cccl/linux-sbsa/cuda_cccl-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "0985a1a4fe3f1e1b68d90909a1cad922194b111c5c965098978b66038c700436",
-      "md5": "ef44af859b3c9f4030029879b3c1fd99",
-      "size": "932348"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_cccl/windows-x86_64/cuda_cccl-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "4fe0460b101887a62fd8ceb1e518926439148c23ec95ef41b694c583031392e9",
-      "md5": "886a846848192218aee2bf8982116aa7",
-      "size": "2929962"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_cccl/linux-aarch64/cuda_cccl-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "90166f9066db13bfb017a7a9a1cea52ac7d2d23637b555192f3f071bededa054",
-      "md5": "5904ec75b0853a4d26520f3486da2589",
-      "size": "932860"
-    }
-  },
-  "cuda_compat": {
-    "name": "CUDA compat L4T",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_compat/LICENSE.txt",
-    "version": "12.6.36890662",
-    "linux-aarch64": {
-      "relative_path": "cuda_compat/linux-aarch64/cuda_compat-linux-aarch64-12.6.36890662-archive.tar.xz",
-      "sha256": "007cdab536bf0a1ec274faff73cde2233f3ccfe0e6dba2b015fb1b527e7e231f",
-      "md5": "de7405e0e2e570b52d16dedc14ebc44e",
-      "size": "19628624"
-    }
-  },
-  "cuda_cudart": {
-    "name": "CUDA Runtime (cudart)",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_cudart/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "75af44a162ee204adf0afcb81bf0448d64baee787d9d694e92722dbbcd05a42c",
-      "md5": "f6d4b5eeb13842c383a4ba153e819bbb",
-      "size": "1125188"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "c2efb179cf90aa18c6fd4f7a7103d43ead400f0af1859033a19478a45bca8f62",
-      "md5": "2759642f20c8aa441b20dc13cf4e3d93",
-      "size": "1113088"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "c66badb16921c4acb7abc38f211d530c2f290bd52c2cbdb5fb12095dc6eab0a9",
-      "md5": "92866e246041dc9edce483ed0d60972d",
-      "size": "2512085"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_cudart/linux-aarch64/cuda_cudart-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "061fd21ab9274172094f903708d44af6ecbd0102a77568e3304d76d9fca27308",
-      "md5": "044127d6f6b3c76a430a52aa88339f84",
-      "size": "1176084"
-    }
-  },
-  "cuda_cuobjdump": {
-    "name": "cuobjdump",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_cuobjdump/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "2e46b5b095625686e7909c18678e93e0654aa71b52af544f3aa0d55c260e7f90",
-      "md5": "479852ce6a592b6d8d8aa0cc37a055c5",
-      "size": "218612"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "b858cabd5894544e4f5f99f003f030d67633b93c90a09593251e0dd980ff132b",
-      "md5": "0c5a857d08f3519eca810f6b16aebfc1",
-      "size": "208872"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "b6a75a68cd6c8320f9c4a12921c5b05c8995d2e6035c502f24b691f7b9a09b86",
-      "md5": "cd98acb1d89bf5aece441d0464ef1d8e",
-      "size": "4248446"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_cuobjdump/linux-aarch64/cuda_cuobjdump-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "5c5e817580f6e9324928e9d27babb5d0c2880159fbe16ccd1cebba7c5989af5c",
-      "md5": "3d42cd9cf6fe46c3e3d2fa4ef9aa8a84",
-      "size": "196380"
-    }
-  },
-  "cuda_cupti": {
-    "name": "CUPTI",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_cupti/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "0f6e58132433617ab1ca279e0cfc1d82737d2320061ab7033a6e32f23f9fb25f",
-      "md5": "02e5720dcfe7e484b8e42a69fa2dd6c8",
-      "size": "13774776"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "9b203ba8cf9265efb4a518e6911d2f2a4353a489c11e7c9b4f043b0feb6d2aea",
-      "md5": "4237cc74796efbbee160c607a5afca23",
-      "size": "11196596"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "3c8aceca20d531ab5928027c132cc1f2cd0d4ad119e3d0cba27fce06142f431c",
-      "md5": "cfe3a2a820ab0b50ff2be3e5b9963798",
-      "size": "10981748"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_cupti/linux-aarch64/cuda_cupti-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "cb033b7b180a99485dca32db3f07642577d42fc30943f5cee7a751a971c3d1a5",
-      "md5": "a253a65389ee2139494ba124be9b1ae0",
-      "size": "4087960"
-    }
-  },
-  "cuda_cuxxfilt": {
-    "name": "CUDA cuxxfilt (demangler)",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_cuxxfilt/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "ce83cae28ce59bc57c08d95f2af9ee094f0ef436e28788822b3ac63dd90769a3",
-      "md5": "f8c4ab23d0980b980b8e1a9edf381f96",
-      "size": "188484"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "985bdff002d46aa2a3a352551f91d1de059c6a9464c982a66284e48ce418161e",
-      "md5": "625e38128834233777fc62c12ec62c3e",
-      "size": "176852"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "5346a24fea309c37299f88180c99a11156d5a0e2e7f69fc18e79db805e86e89f",
-      "md5": "5940e132242f420b511307aba509221d",
-      "size": "170742"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_cuxxfilt/linux-aarch64/cuda_cuxxfilt-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "899f215d054bd6ce7e18518313ef218c75781ea32d3b9827e66d6ce4780ba820",
-      "md5": "41a0d96e8558d8f0795a68724a7a62cc",
-      "size": "170564"
-    }
-  },
-  "cuda_demo_suite": {
-    "name": "CUDA Demo Suite",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_demo_suite/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_demo_suite/linux-x86_64/cuda_demo_suite-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "0a088cf533d444d85e555ac2fce026af0d9563a3837ff42dc2b1e0518fc91645",
-      "md5": "4038521ac9f6ceef17500b8ca980c3a9",
-      "size": "4016660"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_demo_suite/windows-x86_64/cuda_demo_suite-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "98f8a84a854a0d04cd4674a39909d385658efc0b0b437fe2b45eff46c6a6d1d6",
-      "md5": "df0c9397780e8d335701136bc28ef4c1",
-      "size": "5065769"
-    }
-  },
-  "cuda_documentation": {
-    "name": "CUDA Documentation",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_documentation/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_documentation/linux-x86_64/cuda_documentation-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "935605cc2e312e194730200f25d42307dc7bd59e991c97f62367851b504b0c6a",
-      "md5": "17e0c8a99474c49aab86c0c4a77b5664",
-      "size": "67284"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_documentation/linux-sbsa/cuda_documentation-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "ea7c7f817d2f2ebbd7a43b60298ff9081934a5d090ac437af2fe689194d1e2ae",
-      "md5": "d03b24f940b859a110226606628123e2",
-      "size": "67256"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_documentation/windows-x86_64/cuda_documentation-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "c23005736c9c37bac18235217062d8c4afb6281e3f128b7267b77f93145bfd44",
-      "md5": "efa4911d884b192a35e6db5b162daea0",
-      "size": "105658"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_documentation/linux-aarch64/cuda_documentation-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "4c7435524a1a63617034718dec2a5e6555987662f108e783853730b10c75ec37",
-      "md5": "c28d9938105f701033998ce437e9be63",
-      "size": "67152"
-    }
-  },
-  "cuda_gdb": {
-    "name": "CUDA GDB",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_gdb/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "67eacd5a8800656e7fe5da2e13a3f8ae44c77f8602044cd698c2b7089e1e1def",
-      "md5": "018d371b2d2a22dbf9284fc901982f55",
-      "size": "64552872"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "ede4cc0df5d9e926cc32d89bacd83959ba10995517e1a9f3a34cfdde2d96e1fb",
-      "md5": "9891a9722f245d01a1dd1ed1082b48cb",
-      "size": "43519672"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_gdb/linux-aarch64/cuda_gdb-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "1cbe8ebda2021fbf7a46a5e60d11b5f0207199a278a25d7a1596359dfc5697b9",
-      "md5": "a9793f512a702f16fd9666d0d2494513",
-      "size": "43420800"
-    }
-  },
-  "cuda_nsight": {
-    "name": "Nsight Eclipse Edition Plugin",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nsight/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_nsight/linux-x86_64/cuda_nsight-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "ccd4ee4c869a4a974b7d4ef034f8031759986d2ef26134ca9e434a843e8a4042",
-      "md5": "c039492390bc6a0cc5a765f4d9701c3d",
-      "size": "118683048"
-    }
-  },
-  "cuda_nvcc": {
-    "name": "CUDA NVCC",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvcc/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "4336a230269db14336ca1f727a0502631390a52d37c17d3bde05ccda5d534406",
-      "md5": "87a4f1258aba2e8fa23e314854581bcc",
-      "size": "50046060"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "06112bf1cc0cfb6b881a2e0420cb4611b6d701decbb195fbfb4f0e9966a42006",
-      "md5": "9fccd171e3f1bf757e782bdc0b893aa9",
-      "size": "43972764"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "03282a36fb98c2f227877a62efd04c36b1ab01fb1b676d9edbd0b10179e0a40a",
-      "md5": "9898c14c601e235be49e91986c482570",
-      "size": "79358872"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvcc/linux-aarch64/cuda_nvcc-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "468c5c31a49740cae8edff724aad10a0f20c5ca7fb9eef54881c01f68a48d713",
-      "md5": "27549d26cac1a783bb94123ff0f1fc8e",
-      "size": "45395828"
-    }
-  },
-  "cuda_nvdisasm": {
-    "name": "CUDA nvdisasm",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvdisasm/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "ba60cc8c9cfabb399b70aa49ee3428f7c489330b0aa7c8616121651e56dacc3e",
-      "md5": "af4b438995e57268bd30d5c48865eec6",
-      "size": "49896088"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "7ed318e59165e4d838df65618042b139f7743b80c22f3f28764287732503f52b",
-      "md5": "11ca1a4823e20f3f1eed5eba1b4cbdee",
-      "size": "49812164"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "9ac787efbcd20c4c871038ee5ca1c0757139990b25ea90d368aa9c1759952be6",
-      "md5": "21aeff3b5a59917fa77c03899d83b0f6",
-      "size": "50158278"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvdisasm/linux-aarch64/cuda_nvdisasm-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "d9bd48904d11a707988201566478eb3dc50b04e40d7eff8db005089c21d1e00c",
-      "md5": "df5f113ba7ccbb1205a42b54837577e4",
-      "size": "49821444"
-    }
-  },
-  "cuda_nvml_dev": {
-    "name": "CUDA NVML Headers",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvml_dev/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "db21efb8e2f3d05196aef2b41378f96955312e539ffa3d0c4bc98baa04128376",
-      "md5": "2b31fcc6f03341648e70f50ba35eb4d2",
-      "size": "145524"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "2ebfa603850fd1498189b67d4a00ca6e34aea25dd4d0c761c2bc8ceafa6db26f",
-      "md5": "80f4ca0debd6732b259d29a39cd060aa",
-      "size": "148308"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "700e17949a17db4bc7703f9140c56eb1eb9ec7ee79bba76b072ec17eacada5ef",
-      "md5": "8d002e05434bc0af06daa4db5fdde103",
-      "size": "129922"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvml_dev/linux-aarch64/cuda_nvml_dev-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "611871b70d3ca2a5e64e1bd54365ca616a51fb89013145f210b844edf9e07ae7",
-      "md5": "4a55b8d6f29581fbfe8f8881c53ef0bf",
-      "size": "148376"
-    }
-  },
-  "cuda_nvprof": {
-    "name": "CUDA nvprof",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvprof/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvprof/linux-x86_64/cuda_nvprof-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "2df45141995feed32fd8ca0a88738604a4d61989b7d4394caf868f1b92d63d2b",
-      "md5": "625d280a5aaa7c01bf1868d233eccdca",
-      "size": "2437928"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvprof/windows-x86_64/cuda_nvprof-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "7d7f6cb89fc22c8b711a48f9deceaf21908014ab07c44d1a53e064b4bcd26582",
-      "md5": "21689852da1b96726c3aef752d499451",
-      "size": "1703120"
-    }
-  },
-  "cuda_nvprune": {
-    "name": "CUDA nvprune",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvprune/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "8ad2a26164cfaea08038363ebe9628503abba5440a708800f013771d1eec0f03",
-      "md5": "6924ca0576c035274e1af87b139b58c4",
-      "size": "57032"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "9de86514d4262bd8af499631fac3f40d8a1f002983342990d511219224b6e498",
-      "md5": "f469834a24a2a457c6d0f18e3d7cf511",
-      "size": "48852"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "9a5abccbbd8132417a86f2419f52a93ca48272a9d89336f060225bf955f7ee2c",
-      "md5": "c533e2163250873eb6d34ff02a48a0a8",
-      "size": "146652"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvprune/linux-aarch64/cuda_nvprune-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "f3c8410ceb349304303c44a8b8385411403db20a6df336ed67bb135683df4f11",
-      "md5": "3e51c413f08ea3cdad1291ae73f06be7",
-      "size": "50688"
-    }
-  },
-  "cuda_nvrtc": {
-    "name": "CUDA NVRTC",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvrtc/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "e8f85fc2f9a7e32838723f2f138662a87e3d74eb05ff3a864f1059e7400d9bb6",
-      "md5": "5a1dd9e80c805aed8054f650cbf866a4",
-      "size": "34417392"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "7c19bbdea7cf054d0dc42db7c619c754b590006a60284e7ffdfd8be327c69ed1",
-      "md5": "b110c7c43146f499a5a6ad0e9a4e442b",
-      "size": "31938896"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "0838c4b8e0a4ed60af8028b2e57ca18410922df7550bf8eb175d61e384f165d3",
-      "md5": "0768af782ab53263957fe781997f478e",
-      "size": "187470695"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvrtc/linux-aarch64/cuda_nvrtc-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "5fd36dcf809771befc30b6a7b4a652c1e479dc1e6e6f9edc4eb20c26b0eddb02",
-      "md5": "ab661283879e8128c99f4fcc7966e25d",
-      "size": "33106688"
-    }
-  },
-  "cuda_nvtx": {
-    "name": "CUDA NVTX",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvtx/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "bb70f2dc55a7475b073edc681254e4b5b428bdd49c003bdb8628df5b8ecc4690",
-      "md5": "426e58e33f4571b880f0ad0b8dc61d7c",
-      "size": "48556"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "10340336b529157ab47d34ede3a4bc253097a99d17cd3cb8b8c1b677c1a99a89",
-      "md5": "bab7efe3802a7b00d073bab57fd7a8ff",
-      "size": "49140"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "694786f26f72c9d7d5980e685ec28e2e8936a94613c90c89a4c57bf61273030a",
-      "md5": "583f4da262c770019914069c3b286e52",
-      "size": "65837"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_nvtx/linux-aarch64/cuda_nvtx-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "50febf6a40ff0d684c7dded5b855a710927a68968685e9e70894ce80e20ed7d1",
-      "md5": "64ffd8be03399c479921c9c337ecf9cf",
-      "size": "51752"
-    }
-  },
-  "cuda_nvvp": {
-    "name": "CUDA NVVP",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_nvvp/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_nvvp/linux-x86_64/cuda_nvvp-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "a81bb02d101e32317c055fd836f3cc4a2450beb69f379ed7802c82ccf4b728a8",
-      "md5": "dc9161723ee6e8ba2ba7445784d59ad6",
-      "size": "117718700"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_nvvp/windows-x86_64/cuda_nvvp-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "62504d9dbe2eaa61a2cb22d55b66e666e4a16498e4e2477ed0994010ebb13c74",
-      "md5": "f5371255f42d24f503915e90ac4fd9da",
-      "size": "120342243"
-    }
-  },
-  "cuda_opencl": {
-    "name": "CUDA OpenCL",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_opencl/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "8cf5d1e7e499d984a4edf324d437feb760fe1d968d237c3cdce5ddcbcfec74c3",
-      "md5": "1593cf3441acda8079d44db60e5745fd",
-      "size": "92328"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "f9490978dff3adc505a662271f391136dba14e62e16c8ca18beb737a1a85a1dd",
-      "md5": "539317476d135a4da603d6f9325bc85f",
-      "size": "137329"
-    }
-  },
-  "cuda_profiler_api": {
-    "name": "CUDA Profiler API",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_profiler_api/LICENSE.txt",
-    "version": "12.6.37",
-    "linux-x86_64": {
-      "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-12.6.37-archive.tar.xz",
-      "sha256": "11795a3d7fe0ce551aa1ccaaa363b6581f363de8648d8d1b0221c77a6abb4906",
-      "md5": "443337cfc10f5abe9a6a35e52f86238b",
-      "size": "16184"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-12.6.37-archive.tar.xz",
-      "sha256": "75f6477808e2685eafded60334d1f1d25ab410b84d285303f8486ed3812cdfb1",
-      "md5": "185956bcbc7ce765cac2d0d986276741",
-      "size": "16184"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "4755d260fb95d029f1cbe050a2b881beaf1a0cc2d004f431d7559c40299c3484",
-      "md5": "d1c59886f99430271031f93f1fada4fe",
-      "size": "20222"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_profiler_api/linux-aarch64/cuda_profiler_api-linux-aarch64-12.6.37-archive.tar.xz",
-      "sha256": "f347b67749067c3815821e1fbe6b2aff50f82ac4c97d53a54c575142b117afac",
-      "md5": "a0133a431055a4e3ec5ecb75f6cfcc61",
-      "size": "16168"
-    }
-  },
-  "cuda_sanitizer_api": {
-    "name": "CUDA Compute Sanitizer API",
-    "license": "CUDA Toolkit",
-    "license_path": "cuda_sanitizer_api/LICENSE.txt",
-    "version": "12.6.34",
-    "linux-x86_64": {
-      "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-12.6.34-archive.tar.xz",
-      "sha256": "c7c11f19000b06fa722dc601eeb63ae947cb431cbf2bc47f6e20623977026804",
-      "md5": "1f9bdaab65a6633744b8d641dc6b3b29",
-      "size": "9545036"
-    },
-    "linux-sbsa": {
-      "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-12.6.34-archive.tar.xz",
-      "sha256": "32c5b3ab3e98d0539abaedf24f2339bddbee50fc3d13fec79be6328e747ed737",
-      "md5": "195ef2a24b21455ffd49248d5dfd89db",
-      "size": "7301920"
-    },
-    "windows-x86_64": {
-      "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-12.6.34-archive.zip",
-      "sha256": "c03df7f2f82653d19fcaa391fd27ab135eada49f037b07a217b5e65e6b9722de",
-      "md5": "a3899421789890cd31481a44f5be5430",
-      "size": "9741696"
-    },
-    "linux-aarch64": {
-      "relative_path": "cuda_sanitizer_api/linux-aarch64/cuda_sanitizer_api-linux-aarch64-12.6.34-archive.tar.xz",
-      "sha256": "702de338886684a50c98452c8d13ad72e4ddebd534d0026e0ca8a08082747098",
-      "md5": "df7ff3e952c39fc7f53eafad2de0380d",
-      "size": "3944532"
-    }
-  },
-  "fabricmanager": {
-    "name": "NVIDIA Fabric Manager",
-    "license": "NVIDIA Driver",
-    "license_path": "fabricmanager/LICENSE.txt",
-    "version": "560.28.03",
-    "linux-x86_64": {
-      "relative_path": "fabricmanager/linux-x86_64/fabricmanager-linux-x86_64-560.28.03-archive.tar.xz",
-      "sha256": "306fcba1b9eee60303b3f3e9b65c42be73874bd0c0fbfcde9d9132e66c71f3f1",
-      "md5": "c57ccb8df7bc142ffdca05678d2f0546",
-      "size": "6071684"
-    },
-    "linux-sbsa": {
-      "relative_path": "fabricmanager/linux-sbsa/fabricmanager-linux-sbsa-560.28.03-archive.tar.xz",
-      "sha256": "54c60d00cafdff69f678617ef98d0d18b775a6b371c27f62437c9e10e59179d4",
-      "md5": "15fb812d5da343fe581485e023f253ee",
-      "size": "5483676"
-    }
-  },
-  "imex": {
-    "name": "Nvidia-Imex",
-    "license": "NVIDIA Proprietary",
-    "license_path": "imex/LICENSE.txt",
-    "version": "560.28.03",
-    "linux-x86_64": {
-      "relative_path": "imex/linux-x86_64/nvidia-imex-linux-x86_64-560.28.03-archive.tar.xz",
-      "sha256": "cb55326901e0725484c5ebb95fe0c9f0077cfa2d1a3f0f5e59a7fe62e798b1c1",
-      "md5": "d82ac4203f2e2921cc818cf954cca747",
-      "size": "7419404"
-    },
-    "linux-sbsa": {
-      "relative_path": "imex/linux-sbsa/nvidia-imex-linux-sbsa-560.28.03-archive.tar.xz",
-      "sha256": "82553814c8f2b5032ea337292b250db69dd6b5c5b6986e306b539b2dc4313597",
-      "md5": "f2b92c8868f6e992e0f77456d7388fc5",
-      "size": "6617548"
-    }
-  },
-  "libcublas": {
-    "name": "CUDA cuBLAS",
-    "license": "CUDA Toolkit",
-    "license_path": "libcublas/LICENSE.txt",
-    "version": "12.6.0.22",
-    "linux-x86_64": {
-      "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-12.6.0.22-archive.tar.xz",
-      "sha256": "1bac7ba106e19d7f8d40a60b1eec8decbd9522718db15df043b4329225923d5f",
-      "md5": "4c5c65db9d9577988cc5fe665ae354b7",
-      "size": "498284668"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-12.6.0.22-archive.tar.xz",
-      "sha256": "a4e5cc7dd46010850330641938b3167c705197d6db7503e97dd43aa6fb1d12fa",
-      "md5": "710728404b3522dbfc776b4a65d6d539",
-      "size": "496692428"
-    },
-    "windows-x86_64": {
-      "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-12.6.0.22-archive.zip",
-      "sha256": "4f38ba0ab036296bcc48727cc3ed27e633911c0fc5dccb60d5131657b1a58002",
-      "md5": "2f4538b86d009c2af3267a6e57b31ba6",
-      "size": "404037803"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcublas/linux-aarch64/libcublas-linux-aarch64-12.6.0.22-archive.tar.xz",
-      "sha256": "8c98b14e527e555f969ffacb86baa11eb1a96370ba57e7c8bb5138236136a907",
-      "md5": "28eb394e5142d2d4b0051f4aca49ae1a",
-      "size": "441196020"
-    }
-  },
-  "libcudla": {
-    "name": "cuDLA",
-    "license": "CUDA Toolkit",
-    "license_path": "libcudla/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-aarch64": {
-      "relative_path": "libcudla/linux-aarch64/libcudla-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "7c16a6701a815afbf90c14e63f8319525a8fef6bcc7388071c904be016ab2efd",
-      "md5": "00f3e39fa30128fc035226c3d02466be",
-      "size": "38568"
-    }
-  },
-  "libcufft": {
-    "name": "CUDA cuFFT",
-    "license": "CUDA Toolkit",
-    "license_path": "libcufft/LICENSE.txt",
-    "version": "11.2.6.28",
-    "linux-x86_64": {
-      "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-11.2.6.28-archive.tar.xz",
-      "sha256": "9af45404b4ae48ec44c564c5e2cbb896d89e10b66f68fa32e47dbdb0e62bdb20",
-      "md5": "327c338b78228fa497d4f1aba2e3f6cb",
-      "size": "453141340"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-11.2.6.28-archive.tar.xz",
-      "sha256": "d9042f93b5222161df3495bc6eb8cc9516cf618c1bf778b39adf589d46119893",
-      "md5": "fca04fbab460746985e72d778c68c281",
-      "size": "453107820"
-    },
-    "windows-x86_64": {
-      "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-11.2.6.28-archive.zip",
-      "sha256": "1eb247d48ae39a259e7d65a1bd6face05cedc37cdee3c26d8a5fcf7492c3444a",
-      "md5": "b19929277b56d6fd17a036b30e38e5a0",
-      "size": "189989045"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcufft/linux-aarch64/libcufft-linux-aarch64-11.2.6.28-archive.tar.xz",
-      "sha256": "27a8d511accf18c58126d71a069974a4d13d0d5ad003be0813b503b85a3ac232",
-      "md5": "b361a83296efa4c16f6d1a542c534655",
-      "size": "453208548"
-    }
-  },
-  "libcufile": {
-    "name": "CUDA cuFile",
-    "license": "CUDA Toolkit",
-    "license_path": "libcufile/LICENSE.txt",
-    "version": "1.11.0.15",
-    "linux-x86_64": {
-      "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.11.0.15-archive.tar.xz",
-      "sha256": "735783b817edd5c4431df5f4b5d5ee3b00496441148243155024da3d82da3d15",
-      "md5": "ebe5475327ddac9df3efed272f0e915b",
-      "size": "41836036"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.11.0.15-archive.tar.xz",
-      "sha256": "9e3e41ac3ae9e368a2aaee2518557cfdb34c1f1db72e094777f59f84b424688d",
-      "md5": "90f2daf2071c06a5ebccd1d763397c1b",
-      "size": "41283512"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcufile/linux-aarch64/libcufile-linux-aarch64-1.11.0.15-archive.tar.xz",
-      "sha256": "697132545001080d0138a8303eccc3877974c2188099dff9b232658cac8aaa7e",
-      "md5": "da8378c3116a5eaa5b412fd81595be34",
-      "size": "41270500"
-    }
-  },
-  "libcurand": {
-    "name": "CUDA cuRAND",
-    "license": "CUDA Toolkit",
-    "license_path": "libcurand/LICENSE.txt",
-    "version": "10.3.7.37",
-    "linux-x86_64": {
-      "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.3.7.37-archive.tar.xz",
-      "sha256": "92575006cd1fcb55edc91c5be660de5f94c796d8c840b5827a52d18168fda099",
-      "md5": "f6eaaed3e3ab457092a34e715d19b875",
-      "size": "81727424"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.3.7.37-archive.tar.xz",
-      "sha256": "ede18730ce95c0c4492a952216470cab2c82163f19d26006c66919f8dcfde58d",
-      "md5": "7100a53721b9aa0a525306c4464ee87c",
-      "size": "81711744"
-    },
-    "windows-x86_64": {
-      "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.3.7.37-archive.zip",
-      "sha256": "5db79007bde6f0cb2d1f062c1c4d51465f6b6a56173e575b140eeae0f9c5ee4f",
-      "md5": "6b59bb25ca870321a6841209d4fc22f1",
-      "size": "55078901"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcurand/linux-aarch64/libcurand-linux-aarch64-10.3.7.37-archive.tar.xz",
-      "sha256": "1f2346a36ad8b989432583fea0186ba2f6c84bfb0a0cd1b35b7261763161d53f",
-      "md5": "7c7f528988b69c3b9b95fa7947aabc5c",
-      "size": "83950692"
-    }
-  },
-  "libcusolver": {
-    "name": "CUDA cuSOLVER",
-    "license": "CUDA Toolkit",
-    "license_path": "libcusolver/LICENSE.txt",
-    "version": "11.6.4.38",
-    "linux-x86_64": {
-      "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-11.6.4.38-archive.tar.xz",
-      "sha256": "625801d29840f6d022b6af73c7db9638c439423d97b504edf83bc27a2bf7ef54",
-      "md5": "affc3901970e0ceaaccfb15ff30492e8",
-      "size": "129942132"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-11.6.4.38-archive.tar.xz",
-      "sha256": "df97eb51b2669c3951d3e3ca41a33a848e1b7461f26eeac7e6cc6b6d043bd82b",
-      "md5": "4744321a9a6dc000f079c36a22e78efa",
-      "size": "129208412"
-    },
-    "windows-x86_64": {
-      "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-11.6.4.38-archive.zip",
-      "sha256": "3d82c16f8331707aa3ca516a1beaaca0e8169f6e34991d0d824873cfe6197044",
-      "md5": "050b7da685672e1e2cc8ab1242318bff",
-      "size": "126191983"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcusolver/linux-aarch64/libcusolver-linux-aarch64-11.6.4.38-archive.tar.xz",
-      "sha256": "2ffbabc3fd9c9bd0a482123673bc5c57c2e805d0ad864678f37cab93551000cf",
-      "md5": "095ca68e20643519e26b5439aadaeb27",
-      "size": "141678100"
-    }
-  },
-  "libcusparse": {
-    "name": "CUDA cuSPARSE",
-    "license": "CUDA Toolkit",
-    "license_path": "libcusparse/LICENSE.txt",
-    "version": "12.5.2.23",
-    "linux-x86_64": {
-      "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.5.2.23-archive.tar.xz",
-      "sha256": "ee3ec738f7dccb19d91b0d0714f56090369d4adeae5eade259f84d44281da311",
-      "md5": "53a2c05f694ce6e263ef38c71012e3ca",
-      "size": "236907508"
-    },
-    "linux-sbsa": {
-      "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.5.2.23-archive.tar.xz",
-      "sha256": "d9981407c6af8a3ed07d956f888426093a34a81fd9199d020c28714509ee050e",
-      "md5": "f7617eac8c5a51d104d99ab7189c0e06",
-      "size": "236556584"
-    },
-    "windows-x86_64": {
-      "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.5.2.23-archive.zip",
-      "sha256": "8ca7f006ecdd89ba1faf7b7eac2c0b6abfabe1c732f4520a82c653f80fc50cff",
-      "md5": "d03e9f50f9d10d400d56a1f63805f376",
-      "size": "212353352"
-    },
-    "linux-aarch64": {
-      "relative_path": "libcusparse/linux-aarch64/libcusparse-linux-aarch64-12.5.2.23-archive.tar.xz",
-      "sha256": "39f2080143d9d97a3c075c9310c4380350eb44ea96ab59e5b198e4984da6253e",
-      "md5": "ca7b3af07228794bdad2267e914e765e",
-      "size": "254625232"
-    }
-  },
-  "libnpp": {
-    "name": "CUDA NPP",
-    "license": "CUDA Toolkit",
-    "license_path": "libnpp/LICENSE.txt",
-    "version": "12.3.1.23",
-    "linux-x86_64": {
-      "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-12.3.1.23-archive.tar.xz",
-      "sha256": "ce1981caf8b083b92fba9f16b14a1fba8e8087f702f354155abfd29ee71170e6",
-      "md5": "c0573257ddd5639fcb3807a8f9a50a9c",
-      "size": "182782160"
-    },
-    "linux-sbsa": {
-      "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-12.3.1.23-archive.tar.xz",
-      "sha256": "a3c4a3c2f3110adf41db621585ac12fec153bef36be75f06af3a4353566c6455",
-      "md5": "068a8fe22dbd11ca14583821bb2893e3",
-      "size": "182334704"
-    },
-    "windows-x86_64": {
-      "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-12.3.1.23-archive.zip",
-      "sha256": "fdc4eb5217a6c13d8075cb9c57ab3ebdd4a194358231d90b53c6ab7b19d830fe",
-      "md5": "8ed6ca830492f364a8ef8366310f1c26",
-      "size": "154934891"
-    },
-    "linux-aarch64": {
-      "relative_path": "libnpp/linux-aarch64/libnpp-linux-aarch64-12.3.1.23-archive.tar.xz",
-      "sha256": "fce78a19918f61538b0215f32f816e105e3102ddd16917535deec6e9b94e2460",
-      "md5": "4e0303cdcb0286295615724d8f803558",
-      "size": "200211544"
-    }
-  },
-  "libnvfatbin": {
-    "name": "NVIDIA compiler library for fatbin interaction",
-    "license": "CUDA Toolkit",
-    "license_path": "libnvfatbin/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "039d2a6be8ed7208a5ba3a3c04afdd423b524f9f747c73f6165d725d2aca70cf",
-      "md5": "607c99694913565205514428821d2145",
-      "size": "909260"
-    },
-    "linux-sbsa": {
-      "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "6b7abcfa16f8c25c554ecd7c4bb6cc6f98b77601ea66ac6d1e698a092c0aec14",
-      "md5": "5e6fbf5ac49fcfcffb7f5664189e4361",
-      "size": "819628"
-    },
-    "windows-x86_64": {
-      "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "80f9ef23d4e3744facedcad62af34ae330a7ab7873405ed8c40f5d2f273f4f5a",
-      "md5": "8934c38ab9147418e2807e4a727a487e",
-      "size": "2180735"
-    },
-    "linux-aarch64": {
-      "relative_path": "libnvfatbin/linux-aarch64/libnvfatbin-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "b40bb546231d434e5bebd961952b82ed3679be1682149c02b9c91d86a176a5b8",
-      "md5": "3a4b1fddd2fb72e00c37fc908b3cc68b",
-      "size": "791412"
-    }
-  },
-  "libnvidia_nscq": {
-    "name": "NVIDIA NSCQ API",
-    "license": "NVIDIA Driver",
-    "license_path": "libnvidia_nscq/LICENSE.txt",
-    "version": "560.28.03",
-    "linux-x86_64": {
-      "relative_path": "libnvidia_nscq/linux-x86_64/libnvidia_nscq-linux-x86_64-560.28.03-archive.tar.xz",
-      "sha256": "8ce02d35b47f7c6ff1078a72a47f24610603b799a5b4e884b06b4e8e4f4e85b0",
-      "md5": "bd8c794531f3672f96132cab2f1e9b89",
-      "size": "357044"
-    },
-    "linux-sbsa": {
-      "relative_path": "libnvidia_nscq/linux-sbsa/libnvidia_nscq-linux-sbsa-560.28.03-archive.tar.xz",
-      "sha256": "93c4838c2705bfcb275fbe9ccaff5cc5fe74753a51de718941638b07da269b62",
-      "md5": "d025d27dc697f6f8b3bd640a752c8229",
-      "size": "351108"
-    }
-  },
-  "libnvjitlink": {
-    "name": "NVIDIA compiler library for JIT LTO functionality",
-    "license": "CUDA Toolkit",
-    "license_path": "libnvjitlink/LICENSE.txt",
-    "version": "12.6.20",
-    "linux-x86_64": {
-      "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-12.6.20-archive.tar.xz",
-      "sha256": "7e57521fc4065f264bd7fd118d267636c2cdf0e542465f281e767e206cf5a794",
-      "md5": "69474f3eba69c334f8246e9ad51d4c23",
-      "size": "29002588"
-    },
-    "linux-sbsa": {
-      "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-12.6.20-archive.tar.xz",
-      "sha256": "a25199ea3a109f216e14bb55c5043feac237f6c5adfdc28e709cbad0a6783317",
-      "md5": "2ffee7213ebbb4cad26da8b2a2e528ee",
-      "size": "26761092"
-    },
-    "windows-x86_64": {
-      "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-12.6.20-archive.zip",
-      "sha256": "e7577c412f7ff3d7f6fde50733ef2af6bcfc4e093f8cb4e282129bc55f5aba06",
-      "md5": "a5bee346c175d408c463c7df166922cb",
-      "size": "153527323"
-    },
-    "linux-aarch64": {
-      "relative_path": "libnvjitlink/linux-aarch64/libnvjitlink-linux-aarch64-12.6.20-archive.tar.xz",
-      "sha256": "33d13a47a84401bae9c66a23613a8fd18862affeb13ee402f27779674e8fa857",
-      "md5": "bc7ae8463e4bba5c761738f53dd443cd",
-      "size": "27928804"
-    }
-  },
-  "libnvjpeg": {
-    "name": "CUDA nvJPEG",
-    "license": "CUDA Toolkit",
-    "license_path": "libnvjpeg/LICENSE.txt",
-    "version": "12.3.3.23",
-    "linux-x86_64": {
-      "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-12.3.3.23-archive.tar.xz",
-      "sha256": "4beb2ee853f791eddd7365bfa2de71456bfc7ee4a7a49a9b14083207f1905a9c",
-      "md5": "4236dbe25a02ee466a583f7c7d011203",
-      "size": "2580132"
-    },
-    "linux-sbsa": {
-      "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-12.3.3.23-archive.tar.xz",
-      "sha256": "85e19a7d31105db44feb986373a079bce0f9aee4b7339d54081d40ed5c6864aa",
-      "md5": "60db48adac8d547382e5b7e6673d2cf4",
-      "size": "2418628"
-    },
-    "windows-x86_64": {
-      "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-12.3.3.23-archive.zip",
-      "sha256": "731e97201a96adb53aa8960db0ab694b4fc289dc5d45ae65599e5fabbeda3d6e",
-      "md5": "ea4c38b5e81067c02bd5709385791c83",
-      "size": "2829128"
-    },
-    "linux-aarch64": {
-      "relative_path": "libnvjpeg/linux-aarch64/libnvjpeg-linux-aarch64-12.3.3.23-archive.tar.xz",
-      "sha256": "5aea63a5f39ee50e9c5a7658081bf90a7f9c5414a1e37b2c2f9e47d9b7c2b75c",
-      "md5": "937841101629bd756ff7284b958ad652",
-      "size": "2561560"
-    }
-  },
-  "libnvsdm": {
-    "name": "LIBNVSDM",
-    "license": "NVIDIA",
-    "license_path": "libnvsdm/LICENSE.txt",
-    "version": "560.28.03",
-    "linux-x86_64": {
-      "relative_path": "libnvsdm/linux-x86_64/libnvsdm-linux-x86_64-560.28.03-archive.tar.xz",
-      "sha256": "4dbdefde4ef7887706f75dc364efa1406c771c34f7de5704d0eeca563b9695b5",
-      "md5": "fd5639e9d0f834d759397c9be78df3b0",
-      "size": "550168"
-    }
-  },
-  "nsight_compute": {
-    "name": "Nsight Compute",
-    "license": "NVIDIA SLA",
-    "license_path": "nsight_compute/LICENSE.txt",
-    "version": "2024.3.0.15",
-    "linux-x86_64": {
-      "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2024.3.0.15-archive.tar.xz",
-      "sha256": "438fd13ee0bcccbfbbcd71419c9c60a491096d20599e623abc9885e6153929dd",
-      "md5": "4549ef7615fc4b3847b836bcaeee9067",
-      "size": "429309152"
-    },
-    "linux-sbsa": {
-      "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2024.3.0.15-archive.tar.xz",
-      "sha256": "6a38835fc5fab866f9d0f4e35d6344f5d82ef6ee98f9e23c3de990a814548eaa",
-      "md5": "dad3d36cb8549a09b162312ecd268d12",
-      "size": "219322980"
-    },
-    "windows-x86_64": {
-      "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2024.3.0.15-archive.zip",
-      "sha256": "4ddaf359f36a8ebc1b9237d297f34d1faa4e8dcba1f0fd3d851956d88c29482b",
-      "md5": "b423290bd7ca8bcde2e4ff506a4458e3",
-      "size": "462192979"
-    },
-    "linux-aarch64": {
-      "relative_path": "nsight_compute/linux-aarch64/nsight_compute-linux-aarch64-2024.3.0.15-archive.tar.xz",
-      "sha256": "5d91f96a99188ee60c05f9f5341d2f8e16f0a27a5e7b9e9d946262084af5fa02",
-      "md5": "d86b14d665e1800de87bb22df5f31f69",
-      "size": "430001220"
-    }
-  },
-  "nsight_systems": {
-    "name": "Nsight Systems",
-    "license": "NVIDIA SLA",
-    "license_path": "nsight_systems/LICENSE.txt",
-    "version": "2024.4.2.133",
-    "linux-x86_64": {
-      "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2024.4.2.133-archive.tar.xz",
-      "sha256": "7e5dae8b23da110462e2b9545360e37d9931a336ac8d4e1e14364fa516acc4db",
-      "md5": "f922c51cb16567c64737486d3cca9edd",
-      "size": "254795020"
-    },
-    "linux-sbsa": {
-      "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2024.4.2.133-archive.tar.xz",
-      "sha256": "9fa78d9f72160dea2a8a4075eaba6dbb61b54126fcec53138aec86df7f052660",
-      "md5": "a186b2aade2f2057e00995c67eeee7b4",
-      "size": "206467024"
-    },
-    "windows-x86_64": {
-      "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2024.4.2.133-archive.zip",
-      "sha256": "77cd8cd2cd4588acf5be36508db71e40e725dbd2c96c89d88ac243e26844d9ef",
-      "md5": "f15fda899004953ff9704b3e5cc594cd",
-      "size": "367169284"
-    }
-  },
-  "nsight_vse": {
-    "name": "Nsight Visual Studio Edition (VSE)",
-    "license": "NVIDIA SLA",
-    "license_path": "nsight_vse/LICENSE.txt",
-    "version": "2024.3.0.24164",
-    "windows-x86_64": {
-      "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2024.3.0.24164-archive.zip",
-      "sha256": "f06b1b9d9e4bcdf6cb44a85c506ecbf55482c4557df02c1906c1d469986b371a",
-      "md5": "e86b066ca8aa0922c2db274757e40dad",
-      "size": "471792358"
-    }
-  },
-  "nvidia_driver": {
-    "name": "NVIDIA Linux Driver",
-    "license": "NVIDIA Driver",
-    "license_path": "nvidia_driver/LICENSE.txt",
-    "version": "560.28.03",
-    "linux-x86_64": {
-      "relative_path": "nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-560.28.03-archive.tar.xz",
-      "sha256": "88cc9982dc18435dad6f62c549736b0680b6df518144331234df3ccd3150512c",
-      "md5": "da1cc544e6655eeace7bc43db04b020d",
-      "size": "377251444"
-    },
-    "linux-sbsa": {
-      "relative_path": "nvidia_driver/linux-sbsa/nvidia_driver-linux-sbsa-560.28.03-archive.tar.xz",
-      "sha256": "bad8d2c150366429538526344c6b9f64d3b4b6c8006fc76bc8e3123c207a9d0d",
-      "md5": "86dd3549f55cb43510a6a2575162cfd9",
-      "size": "289677692"
-    }
-  },
-  "nvidia_fs": {
-    "name": "NVIDIA filesystem",
-    "license": "CUDA Toolkit",
-    "license_path": "nvidia_fs/LICENSE.txt",
-    "version": "2.22.3",
-    "linux-x86_64": {
-      "relative_path": "nvidia_fs/linux-x86_64/nvidia_fs-linux-x86_64-2.22.3-archive.tar.xz",
-      "sha256": "67ac2e05a6388db2824c454e0bdd808d662aa1fe63ad3292471b144fb0c7fad1",
-      "md5": "605ff67650a8ae1f72a9bd8540ed0ee0",
-      "size": "59284"
-    },
-    "linux-sbsa": {
-      "relative_path": "nvidia_fs/linux-sbsa/nvidia_fs-linux-sbsa-2.22.3-archive.tar.xz",
-      "sha256": "1c73cfb016ce4c6b0c99d46084a678a5e062875e1180b556bda624f7648653f6",
-      "md5": "8debe062baaa33cd4283237d112633c4",
-      "size": "59284"
-    },
-    "linux-aarch64": {
-      "relative_path": "nvidia_fs/linux-aarch64/nvidia_fs-linux-aarch64-2.22.3-archive.tar.xz",
-      "sha256": "7d8db9cf65b6c29198a6c29749ffb5aea3367c1adee71c6bd10169fcaca488db",
-      "md5": "076dbd175b9dbacd9a199f29069161e5",
-      "size": "59288"
-    }
-  },
-  "visual_studio_integration": {
-    "name": "CUDA Visual Studio Integration",
-    "license": "CUDA Toolkit",
-    "license_path": "visual_studio_integration/LICENSE.txt",
-    "version": "12.6.37",
-    "windows-x86_64": {
-      "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-12.6.37-archive.zip",
-      "sha256": "ab43531c3a13aeca7eeac35a0027b9063bcc03e9d788e59b7000607856264f9b",
-      "md5": "571995a1fd83da361b0c5f0e8b9c7a61",
-      "size": "533182"
-    }
-  }
-}
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.3.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.3.json
new file mode 100644
index 000000000000..a7b953249717
--- /dev/null
+++ b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.6.3.json
@@ -0,0 +1,1037 @@
+{
+    "release_date": "2024-11-20",
+    "release_label": "12.6.3",
+    "release_product": "cuda",
+    "cuda_cccl": {
+        "name": "CXX Core Compute Libraries",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cccl/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_cccl/linux-x86_64/cuda_cccl-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "9c3145ef01f73e50c0f5fcf923f0899c847f487c529817daa8f8b1a3ecf20925",
+            "md5": "93c6af9115fe841e0b70c61313fd3784",
+            "size": "934952"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cccl/linux-sbsa/cuda_cccl-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "cea5f1487b9ff78a01cadd96e950bfe6fe4bc638849fae81b8739adfdde47146",
+            "md5": "d45c87f6a996db35c91561b1be0a0b19",
+            "size": "934808"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cccl/windows-x86_64/cuda_cccl-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "469b783b6731964170b3d27ae214e97e2a63ec93c57ace3ed4052e6d01261f2e",
+            "md5": "6e472a3821a5eb3e6a4d52aaf87f7757",
+            "size": "2929962"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_cccl/linux-aarch64/cuda_cccl-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "ab8bd5c346ca69c96ac9afb9d317e8cbc0ec8fc32629ca17b38c14b3dede2fb7",
+            "md5": "0726a103aec56a5f726e5868ee6e29c2",
+            "size": "935196"
+        }
+    },
+    "cuda_compat": {
+        "name": "CUDA compat L4T",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_compat/LICENSE.txt",
+        "version": "12.6.36890662",
+        "linux-aarch64": {
+            "relative_path": "cuda_compat/linux-aarch64/cuda_compat-linux-aarch64-12.6.36890662-archive.tar.xz",
+            "sha256": "007cdab536bf0a1ec274faff73cde2233f3ccfe0e6dba2b015fb1b527e7e231f",
+            "md5": "de7405e0e2e570b52d16dedc14ebc44e",
+            "size": "19628624"
+        }
+    },
+    "cuda_cudart": {
+        "name": "CUDA Runtime (cudart)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cudart/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_cudart/linux-x86_64/cuda_cudart-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "f74689258a60fd9c5bdfa7679458527a55e22442691ba678dcfaeffbf4391ef9",
+            "md5": "868af7d55bed8ce473f6a9c1416f846e",
+            "size": "1126072"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cudart/linux-sbsa/cuda_cudart-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "c73c8e5bfe8fcd7468d012c9eebff15063005a3bba44423d541d573dc058de58",
+            "md5": "e0d2f3ee94af8d68bb7e40affd70cb75",
+            "size": "1112288"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cudart/windows-x86_64/cuda_cudart-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "7a313bc0c93b1a50bb03aa9783a199ae70c3b66e2d8084da65e8254a8577b925",
+            "md5": "27da2c088df06222d204c88f3d7e6831",
+            "size": "2512007"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_cudart/linux-aarch64/cuda_cudart-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "d5b8f6f5a2ab34066c267daf5f73f25d2f24ea25d8fa3dce427c196ff07504e7",
+            "md5": "f99fdf8e2a33ec402cc209d650ddb60d",
+            "size": "1175528"
+        }
+    },
+    "cuda_cuobjdump": {
+        "name": "cuobjdump",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuobjdump/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuobjdump/linux-x86_64/cuda_cuobjdump-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "54d0edf14284249baf8e2db1c26c71d079ad7afd1f41779e22f239ff9e8bf60f",
+            "md5": "dd84a355927fff7134e968074d40f82e",
+            "size": "219068"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuobjdump/linux-sbsa/cuda_cuobjdump-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "a55dcccc834b018b994a9592ca20245e5e14449dbb8c61d76e43347e4bfa21b9",
+            "md5": "429926be33ad495c506c5a8036973bf7",
+            "size": "208736"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuobjdump/windows-x86_64/cuda_cuobjdump-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "b9207c09a5d6b34e6bdd8ff2093b3d101ef85f08b34c8ba8d710050b522661ae",
+            "md5": "bee233537c8ea01ca1e22e398d5e97c2",
+            "size": "4248722"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_cuobjdump/linux-aarch64/cuda_cuobjdump-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "c75d148dca4d4672a81a83601f06ae7466367ea5c9a4e61cf74fa7396a437eb4",
+            "md5": "a3c6e47e36427d6e6ffd892b86e174f7",
+            "size": "196188"
+        }
+    },
+    "cuda_cupti": {
+        "name": "CUPTI",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cupti/LICENSE.txt",
+        "version": "12.6.80",
+        "linux-x86_64": {
+            "relative_path": "cuda_cupti/linux-x86_64/cuda_cupti-linux-x86_64-12.6.80-archive.tar.xz",
+            "sha256": "5ef9aa8229f81e16f243ebe5b710a8b6a871374bbe1aeb5b95c0ed35791592b7",
+            "md5": "c7b643aa8744ed25065233e660ce159a",
+            "size": "13922028"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cupti/linux-sbsa/cuda_cupti-linux-sbsa-12.6.80-archive.tar.xz",
+            "sha256": "990b04b1e17c0c29612438b0f31bef94b4c5151f51384a51873a50cb23f88c75",
+            "md5": "216065a718351644ae1eb9010bdd8266",
+            "size": "10877748"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cupti/windows-x86_64/cuda_cupti-windows-x86_64-12.6.80-archive.zip",
+            "sha256": "6b69bad461cd54f6555a11785b6e5878407df5bdc3caeadf2ff729cf45376128",
+            "md5": "c285a8a43b40ae31f258a6b9da95dc36",
+            "size": "11216576"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_cupti/linux-aarch64/cuda_cupti-linux-aarch64-12.6.80-archive.tar.xz",
+            "sha256": "9a3945219e5cf98c8df612681bd1984a9fdad6d86226bb0e99a515d18f736b4b",
+            "md5": "4e825a435ed237ee97370d8a4f9f669c",
+            "size": "4093644"
+        }
+    },
+    "cuda_cuxxfilt": {
+        "name": "CUDA cuxxfilt (demangler)",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_cuxxfilt/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_cuxxfilt/linux-x86_64/cuda_cuxxfilt-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "f8c4c9434621597367ce826f6ad3c0267cf06ca50625b36ff32777604013235d",
+            "md5": "1cd4eb0e893fc3c148e0e435e1ed7cef",
+            "size": "189148"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_cuxxfilt/linux-sbsa/cuda_cuxxfilt-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "b8f82d3dd97fed289f40e8552ead4ddd88db70775074fc3ed06fe89dd17be320",
+            "md5": "161cd522f27d7f213fc7245d2d852d2e",
+            "size": "176760"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_cuxxfilt/windows-x86_64/cuda_cuxxfilt-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "e771414a1d96eb4b89c0759cd2d2f127b929c5c2a0961f176c3a8f0736e94b64",
+            "md5": "8478f284513a59e15e32cfc032f64468",
+            "size": "170746"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_cuxxfilt/linux-aarch64/cuda_cuxxfilt-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "f860a51d5baf19ada53ed9af6746ab7a256290ac9c579d3f9de93756b66e4734",
+            "md5": "ceba05046b5056fa274747cb91fbf3e7",
+            "size": "170252"
+        }
+    },
+    "cuda_demo_suite": {
+        "name": "CUDA Demo Suite",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_demo_suite/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_demo_suite/linux-x86_64/cuda_demo_suite-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "8911660314f06d9e1876be7c4d5ebd432ee7ac19df34b9866bde3ce9be0ac4c6",
+            "md5": "8807586a517743187f0afa4078372196",
+            "size": "4016948"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_demo_suite/windows-x86_64/cuda_demo_suite-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "829480fff285de7668b39d821703bce2f75d564690886ac6970545b4749f7fc3",
+            "md5": "3ac5275c99c7d6696fb84bef9f5c9858",
+            "size": "5065609"
+        }
+    },
+    "cuda_documentation": {
+        "name": "CUDA Documentation",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_documentation/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_documentation/linux-x86_64/cuda_documentation-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "438a9875891b197ce3129a4dfc52e4d30e13b876ddd8ae0dbeb522969a4066c6",
+            "md5": "ac71a1bba443e0c3f53b79af99462356",
+            "size": "67324"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_documentation/linux-sbsa/cuda_documentation-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "b02f326f3e96b847358ecb3dc1de5d0d83fee512b8aea33fe30a5c8b63647eaa",
+            "md5": "18b1833075c0b3c995cc2114dceacf6e",
+            "size": "67144"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_documentation/windows-x86_64/cuda_documentation-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "397931b1bf6981ecbfb5afbbb203e243e6af950a97913577c3ddbcbf9f7eaffb",
+            "md5": "d80708e0d0a696c5e78d84ba876f57d5",
+            "size": "105658"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_documentation/linux-aarch64/cuda_documentation-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "7f05a2d72ea16b75ffffe4389ae295a55a33d98d05bbcf4a987f1fc72b620d09",
+            "md5": "908512080538115b91f70a685c5e56d0",
+            "size": "67140"
+        }
+    },
+    "cuda_gdb": {
+        "name": "CUDA GDB",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_gdb/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_gdb/linux-x86_64/cuda_gdb-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "458cb1c88eb0af9d986071782c48134b9871633b1c7b29b1f73df194b5ae70db",
+            "md5": "314d69883a38d39d0aa7710ff279627e",
+            "size": "64688388"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_gdb/linux-sbsa/cuda_gdb-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "914e6e44ec4174c4961275644e9fa675d3cb7a6962761772d48e414f95dce575",
+            "md5": "2abf0f4d63483c86cca66c898d68d240",
+            "size": "43505780"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_gdb/linux-aarch64/cuda_gdb-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "2cd9a9e949ccd1c5f3aea55fb023eb7fc87d4c1d9ac5bd2ba6301e1aed7631a1",
+            "md5": "cbfdc9bb202a819e48a7336f3a715abe",
+            "size": "43422588"
+        }
+    },
+    "cuda_nsight": {
+        "name": "Nsight Eclipse Edition Plugin",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nsight/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_nsight/linux-x86_64/cuda_nsight-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "9e13b2784eed7c6edad031d5f8561a675370a39c2f6f1e6fb915af31ccfc11d1",
+            "md5": "9b48cfe6dcaef7ed91a162e81b60677a",
+            "size": "118682264"
+        }
+    },
+    "cuda_nvcc": {
+        "name": "CUDA NVCC",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvcc/LICENSE.txt",
+        "version": "12.6.85",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvcc/linux-x86_64/cuda_nvcc-linux-x86_64-12.6.85-archive.tar.xz",
+            "sha256": "840deff234d9bef20d6856439c49881cb4f29423b214f9ecd2fa59b7ac323817",
+            "md5": "727970ed15c7e1b102b7d5e5cc6ded54",
+            "size": "49996208"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvcc/linux-sbsa/cuda_nvcc-linux-sbsa-12.6.85-archive.tar.xz",
+            "sha256": "1b834df41cb071884f33b1e4ffc185e4799975057baca57d80ba7c4591e67950",
+            "md5": "ac245387e81f003e3b4ca85945117ce5",
+            "size": "43942552"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvcc/windows-x86_64/cuda_nvcc-windows-x86_64-12.6.85-archive.zip",
+            "sha256": "3fb9f76b87c37d02f947354be89b718ad5f2c76b6ab47995265bfa3a068a5e14",
+            "md5": "6ca4c0f2ef35c4d74e0ffa5a9d16fe24",
+            "size": "79950764"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvcc/linux-aarch64/cuda_nvcc-linux-aarch64-12.6.85-archive.tar.xz",
+            "sha256": "ef9dfb2c7327e196f8601ed216908de56911578f26e6ab9ac13c3e7dfff784f9",
+            "md5": "fdb7672b28f63bb348aa20b8713a3840",
+            "size": "45536592"
+        }
+    },
+    "cuda_nvdisasm": {
+        "name": "CUDA nvdisasm",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvdisasm/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvdisasm/linux-x86_64/cuda_nvdisasm-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "aeae4d2bdeaaa0b9149f1c6f486d40b248e8f4f5f1fccba42de5ab69337f7252",
+            "md5": "837df3229ef75698f2cafb4cf8431705",
+            "size": "49896188"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvdisasm/linux-sbsa/cuda_nvdisasm-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "aeed7512466923f91f339573c110dd8187a21c110f70fc391510372148de47b5",
+            "md5": "3657a465fd33820850b6aed6452b24fa",
+            "size": "49812236"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvdisasm/windows-x86_64/cuda_nvdisasm-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "f3e52fc4cb3bab0e097c7f5d1ee19ff90bf40f3304aef02281dfde989b5d008c",
+            "md5": "5ab1d53d0a54ff7a01a271a82a466f71",
+            "size": "50158269"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvdisasm/linux-aarch64/cuda_nvdisasm-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "5f9616270bb35bf4bfa519c8ec1097e51e786646800077df2ed0409b3d728b68",
+            "md5": "fe319e2ff5084624209f7348879bcb3e",
+            "size": "49821656"
+        }
+    },
+    "cuda_nvml_dev": {
+        "name": "CUDA NVML Headers",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvml_dev/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvml_dev/linux-x86_64/cuda_nvml_dev-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "bf297acf16ddc9340859180c5395689fcd890c1e3295915851de3977f306d601",
+            "md5": "2153a3e64008e638ce2d5e298534ee1b",
+            "size": "145364"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvml_dev/linux-sbsa/cuda_nvml_dev-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "3083c53ca6fcde4f5a41eebee647fe6b49a408431e1bd53ab5b0a38e4fd2268e",
+            "md5": "7f502ebe3aba5cfae3043922533e218f",
+            "size": "147848"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvml_dev/windows-x86_64/cuda_nvml_dev-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "45f2466ff154a44701388a90913b7d1c4c0ec591f0ec33b3d30464d5c2ffbe8d",
+            "md5": "50774ef4ccf9253357b27389647d2509",
+            "size": "129922"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvml_dev/linux-aarch64/cuda_nvml_dev-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "56abe6ff8e45f1d07433963093557a82ed92689a4ce9bc6f9a5e1c076141c5bb",
+            "md5": "93ad8f14c5ca47c30b3e35b39185db28",
+            "size": "148564"
+        }
+    },
+    "cuda_nvprof": {
+        "name": "CUDA nvprof",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvprof/LICENSE.txt",
+        "version": "12.6.80",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvprof/linux-x86_64/cuda_nvprof-linux-x86_64-12.6.80-archive.tar.xz",
+            "sha256": "c206de5394cd7411f7793fad077f39be235533323b7dc4c1d463f3cdc1cc838d",
+            "md5": "025440d214b5e3a227abd900567afccf",
+            "size": "2438040"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvprof/windows-x86_64/cuda_nvprof-windows-x86_64-12.6.80-archive.zip",
+            "sha256": "a7aba7f1a24d721e659bf058cc1abfeceaad50bdf1cc9f88e1f67d4de5584663",
+            "md5": "f43132255cb5ab3dcdd0241b7c91671b",
+            "size": "1703106"
+        }
+    },
+    "cuda_nvprune": {
+        "name": "CUDA nvprune",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvprune/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvprune/linux-x86_64/cuda_nvprune-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "c633bf85f0263ff01fd2c34bd8341e65363faef775b3127dfdac48d74e6d2b8b",
+            "md5": "7f5b2a558dbc2e98e30f7809b7f469ce",
+            "size": "57080"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvprune/linux-sbsa/cuda_nvprune-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "94e0fb67ac1329b22f1e459aad5bdf0188a65c9f03d8635601fc88180d089199",
+            "md5": "057dd355a4eacf501085b35cfcd63cee",
+            "size": "48972"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvprune/windows-x86_64/cuda_nvprune-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "b586c315e32731794f8bc7b3cbccbeb7f535d361f0191b456f730c70ad74612e",
+            "md5": "a42de97cfad819da9f8a9fb7a82a3281",
+            "size": "146651"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvprune/linux-aarch64/cuda_nvprune-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "d5f69d4b4b88d6da0175c9f8ec44b428867a6675dac166de93995b21b69735d7",
+            "md5": "651d49f5add932ee6a631ef99dc7ba0f",
+            "size": "50800"
+        }
+    },
+    "cuda_nvrtc": {
+        "name": "CUDA NVRTC",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvrtc/LICENSE.txt",
+        "version": "12.6.85",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvrtc/linux-x86_64/cuda_nvrtc-linux-x86_64-12.6.85-archive.tar.xz",
+            "sha256": "a4289ba86f0deeccf4e1d94c58559eae4c8184fcb6eaade8fcab45584e6cf402",
+            "md5": "851ab50afd67e9fb4e4dbd6ca71ee10a",
+            "size": "34380240"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvrtc/linux-sbsa/cuda_nvrtc-linux-sbsa-12.6.85-archive.tar.xz",
+            "sha256": "8b8218447645909934712085cad0de259383b5b3f6fd8beea861959fcdcb3663",
+            "md5": "35bcf1f6ce1bda61a562d089dd499015",
+            "size": "31901268"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvrtc/windows-x86_64/cuda_nvrtc-windows-x86_64-12.6.85-archive.zip",
+            "sha256": "b1221a95a3758561bc73c56905743730f7459cbaff54a4870aa899fa3489219e",
+            "md5": "c76df61d80f9b199ad57ea107cdb948a",
+            "size": "188661594"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvrtc/linux-aarch64/cuda_nvrtc-linux-aarch64-12.6.85-archive.tar.xz",
+            "sha256": "9debdacfd445d7c8c2bb79e90088e45544f3ed194f614d2904ab6a749b7997ca",
+            "md5": "9101fcc6051fd3863984a81f37b99854",
+            "size": "33069060"
+        }
+    },
+    "cuda_nvtx": {
+        "name": "CUDA NVTX",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvtx/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvtx/linux-x86_64/cuda_nvtx-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "d97dd4f3bbc23e57302990c1573f737bea55f3174b2c8e3d19067d9b189a446b",
+            "md5": "7064b8cfa7085a9892c47e8e98ac4f7a",
+            "size": "48536"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_nvtx/linux-sbsa/cuda_nvtx-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "498b10e525d4721c127ddefbd81fd97942c011cebf5fe5cbbd7f71814e038c56",
+            "md5": "d1050b70467d8fc6ab0cb09a678689b7",
+            "size": "49076"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvtx/windows-x86_64/cuda_nvtx-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "d7726a135f5dc25b4222d684aac6ae98e4cc8a53a49a1235c7c6ca175f8e1e0a",
+            "md5": "a1c5ffd55791dc60212bb54ec55cdbe3",
+            "size": "65837"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_nvtx/linux-aarch64/cuda_nvtx-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "38cafee61f9cf1001e3c2b03de3c85fbea1b4c1b5d84f7fdac72ed7c98cb314a",
+            "md5": "d285db42a0e148ee2ded26bce43226c3",
+            "size": "51720"
+        }
+    },
+    "cuda_nvvp": {
+        "name": "CUDA NVVP",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_nvvp/LICENSE.txt",
+        "version": "12.6.80",
+        "linux-x86_64": {
+            "relative_path": "cuda_nvvp/linux-x86_64/cuda_nvvp-linux-x86_64-12.6.80-archive.tar.xz",
+            "sha256": "ff2bd6d98af535e85d8e216b3110f13fb203130fbe132c0a49b02c872fbdbff5",
+            "md5": "327376a9f604166f5bf2f5175fbc7e7e",
+            "size": "117718608"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_nvvp/windows-x86_64/cuda_nvvp-windows-x86_64-12.6.80-archive.zip",
+            "sha256": "30145b90dd0439ca1389f2eed67d40fd03888798a7853ffac3d1221bd618e860",
+            "md5": "78dd9a6c2cc1965f5e549b60eb66bad1",
+            "size": "120343280"
+        }
+    },
+    "cuda_opencl": {
+        "name": "CUDA OpenCL",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_opencl/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_opencl/linux-x86_64/cuda_opencl-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "aaf8aedb89ad5e4a63ccf564a6ec1073ac17863a7ae2a211a5d8127b3e1d09f4",
+            "md5": "5344e01d090f74d5926c45723dabf849",
+            "size": "92304"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_opencl/windows-x86_64/cuda_opencl-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "dc4555a8920f02d2142d266a8516b26cda7cc2609a20adedb8b268c2c4660971",
+            "md5": "f1f052a1c59d63d981ae47c055424313",
+            "size": "137329"
+        }
+    },
+    "cuda_profiler_api": {
+        "name": "CUDA Profiler API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_profiler_api/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_profiler_api/linux-x86_64/cuda_profiler_api-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "0807ec2335ea358a96f984ce08cc0b3d572b5cc486f9082fc3afa9a1773f2a58",
+            "md5": "78ff6eced1fc8d26c94c41fb71af7d71",
+            "size": "16188"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_profiler_api/linux-sbsa/cuda_profiler_api-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "a8401ac3a2a4da39febd73b5008a2f0388f4facf52168b15dd5aefbed46bd481",
+            "md5": "fff49b98490bc2aa06b62bee1ba73f60",
+            "size": "16180"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_profiler_api/windows-x86_64/cuda_profiler_api-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "d0ed383bac1a84d5c1e1d6a3076b80bc581e488093fef5655d55c39a198aea29",
+            "md5": "c66247462b1f770fc9d2798d911e54dd",
+            "size": "20222"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_profiler_api/linux-aarch64/cuda_profiler_api-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "f09f8b865fa07093400faaf1ca24133cf9014d5eebe9596d667687a9e16400f9",
+            "md5": "d0210f5dd6811fb211e2622fe3b7e340",
+            "size": "16176"
+        }
+    },
+    "cuda_sanitizer_api": {
+        "name": "CUDA Compute Sanitizer API",
+        "license": "CUDA Toolkit",
+        "license_path": "cuda_sanitizer_api/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "cuda_sanitizer_api/linux-x86_64/cuda_sanitizer_api-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "6839933c940fe023c133f0e2b41a5d02d4068359a1487ec8bcb82ea9a7237d57",
+            "md5": "d93bcc3e55e23e7c90adb583ca3f854b",
+            "size": "9756336"
+        },
+        "linux-sbsa": {
+            "relative_path": "cuda_sanitizer_api/linux-sbsa/cuda_sanitizer_api-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "686eb7bf05f3dbff6700606f2d65aba7ad413843f7c62cccd7c1433399280c2f",
+            "md5": "b026e2007ae409af19ad6854dd6ea24a",
+            "size": "7252516"
+        },
+        "windows-x86_64": {
+            "relative_path": "cuda_sanitizer_api/windows-x86_64/cuda_sanitizer_api-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "b35cd306e7c61ca224eaf5a4d3a0ee2efb1c8fa6b0fb90f5e2315dcd4c356f71",
+            "md5": "8de75d81500d27768e039efd74fb582e",
+            "size": "9755411"
+        },
+        "linux-aarch64": {
+            "relative_path": "cuda_sanitizer_api/linux-aarch64/cuda_sanitizer_api-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "dbf5b1c1cf51327c449123a80f5b4b3551da3470ff8aa8a11a11902887a6dff8",
+            "md5": "75cda6f13274536fb7f83190739ecd6d",
+            "size": "4105012"
+        }
+    },
+    "fabricmanager": {
+        "name": "NVIDIA Fabric Manager",
+        "license": "NVIDIA Driver",
+        "license_path": "fabricmanager/LICENSE.txt",
+        "version": "560.35.05",
+        "linux-x86_64": {
+            "relative_path": "fabricmanager/linux-x86_64/fabricmanager-linux-x86_64-560.35.05-archive.tar.xz",
+            "sha256": "2e90c351d95d4d5ba2359dbb8ce33d169a585adcbfb888861bed7ab7029bf17a",
+            "md5": "29b695371f46378f7d2da6ffef7b8d0c",
+            "size": "6067832"
+        },
+        "linux-sbsa": {
+            "relative_path": "fabricmanager/linux-sbsa/fabricmanager-linux-sbsa-560.35.05-archive.tar.xz",
+            "sha256": "fe77d0d0d7e0b9082c9d55a601f5408447c825ff19e47e59cbd5d06137a127a2",
+            "md5": "91e8c0678e17479e0c2669ff11263fcc",
+            "size": "5483368"
+        }
+    },
+    "imex": {
+        "name": "Nvidia-Imex",
+        "license": "NVIDIA Proprietary",
+        "license_path": "imex/LICENSE.txt",
+        "version": "560.35.05",
+        "linux-x86_64": {
+            "relative_path": "imex/linux-x86_64/nvidia-imex-linux-x86_64-560.35.05-archive.tar.xz",
+            "sha256": "bc883f4b02cafe57e7abe9160efc1b1f3bdec17c4ae89b50277f0654e702d737",
+            "md5": "74c797604d372ca78c339e88f33f9df5",
+            "size": "7423648"
+        },
+        "linux-sbsa": {
+            "relative_path": "imex/linux-sbsa/nvidia-imex-linux-sbsa-560.35.05-archive.tar.xz",
+            "sha256": "2243a2206554dc653074ded0cbc7112515badf3ad9e5642af3b12eaea8675f9a",
+            "md5": "2fd9e130c8285e28ccb0b261bf43bab9",
+            "size": "6617024"
+        }
+    },
+    "libcublas": {
+        "name": "CUDA cuBLAS",
+        "license": "CUDA Toolkit",
+        "license_path": "libcublas/LICENSE.txt",
+        "version": "12.6.4.1",
+        "linux-x86_64": {
+            "relative_path": "libcublas/linux-x86_64/libcublas-linux-x86_64-12.6.4.1-archive.tar.xz",
+            "sha256": "ec682bac6387f9cdfd0c20b25a16cd6ed0b8b3b7ff42be9eaeb41828e3a72572",
+            "md5": "31f44a2287434fa4d02a96098ec64444",
+            "size": "522827284"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcublas/linux-sbsa/libcublas-linux-sbsa-12.6.4.1-archive.tar.xz",
+            "sha256": "84668dcb2159f9efd912a66ed5afe5d6533b72a81bbabc98b26ac7ac7a36105a",
+            "md5": "cba5edfa0ddf41dc18a56a5198f7d42e",
+            "size": "521142388"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcublas/windows-x86_64/libcublas-windows-x86_64-12.6.4.1-archive.zip",
+            "sha256": "1a87ec80f8c0e5a39badc87010d479930c5b63abd788b3a05bd688a5980a3d07",
+            "md5": "d255e7d0c3716724e4e801393706ada5",
+            "size": "428583217"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcublas/linux-aarch64/libcublas-linux-aarch64-12.6.4.1-archive.tar.xz",
+            "sha256": "3324e0a995794704874c71397964c4739667c279d3e3cb183e482476df9b57ed",
+            "md5": "653242910d499bb5496bcec1ef426aa2",
+            "size": "186089704"
+        }
+    },
+    "libcudla": {
+        "name": "cuDLA",
+        "license": "CUDA Toolkit",
+        "license_path": "libcudla/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-aarch64": {
+            "relative_path": "libcudla/linux-aarch64/libcudla-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "d255c6b436e46d514af4d2899a5166b07204808eaafa6a37539819e360e9cfd1",
+            "md5": "f165e8fb65aa83476b4a3792d5a64eb8",
+            "size": "38464"
+        }
+    },
+    "libcufft": {
+        "name": "CUDA cuFFT",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufft/LICENSE.txt",
+        "version": "11.3.0.4",
+        "linux-x86_64": {
+            "relative_path": "libcufft/linux-x86_64/libcufft-linux-x86_64-11.3.0.4-archive.tar.xz",
+            "sha256": "63a046d51a45388e10612c3fd423bb7fa5127496aa9bb3951a609e8b9d996852",
+            "md5": "de19c7d0e525761fad7b3554ff5dda0c",
+            "size": "476376920"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufft/linux-sbsa/libcufft-linux-sbsa-11.3.0.4-archive.tar.xz",
+            "sha256": "bce2ae627c9fee47d59850f622e28213aa7dc39fec6759505b9195c858f8701d",
+            "md5": "883ad3ffae02618cb111022028faae25",
+            "size": "476669696"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcufft/windows-x86_64/libcufft-windows-x86_64-11.3.0.4-archive.zip",
+            "sha256": "7b3c75e90a907b3a2d215f7c846d67b684c6ddb76369d1bced67d2cdd411014b",
+            "md5": "336ebef70375322fd258796f831b1c8d",
+            "size": "197843242"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcufft/linux-aarch64/libcufft-linux-aarch64-11.3.0.4-archive.tar.xz",
+            "sha256": "beafc176148563833a4271a6913bc318a004037a8b4f5b73904667a33fe6ecb1",
+            "md5": "2a101674bea1630906205187097dd408",
+            "size": "476526352"
+        }
+    },
+    "libcufile": {
+        "name": "CUDA cuFile",
+        "license": "CUDA Toolkit",
+        "license_path": "libcufile/LICENSE.txt",
+        "version": "1.11.1.6",
+        "linux-x86_64": {
+            "relative_path": "libcufile/linux-x86_64/libcufile-linux-x86_64-1.11.1.6-archive.tar.xz",
+            "sha256": "99ee42e0ebf826f13cea9d15d63f54f225ddc42ff87be1427c58be9692ae25bc",
+            "md5": "1cb6fc8741517038ab956e6eb141a262",
+            "size": "41841440"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcufile/linux-sbsa/libcufile-linux-sbsa-1.11.1.6-archive.tar.xz",
+            "sha256": "fda8d0491f9e3311adb317841893a531737b82316187619e2116d86d7a84faaf",
+            "md5": "9a3dcdf43d42e78ac29d366c46c17764",
+            "size": "41290172"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcufile/linux-aarch64/libcufile-linux-aarch64-1.11.1.6-archive.tar.xz",
+            "sha256": "2d2e461830748ebb508be8cc93c804486618dbd6a53de13fb7976d71a481013a",
+            "md5": "aed61fb0c12b25f8dcb8c80c82c6923f",
+            "size": "41280828"
+        }
+    },
+    "libcurand": {
+        "name": "CUDA cuRAND",
+        "license": "CUDA Toolkit",
+        "license_path": "libcurand/LICENSE.txt",
+        "version": "10.3.7.77",
+        "linux-x86_64": {
+            "relative_path": "libcurand/linux-x86_64/libcurand-linux-x86_64-10.3.7.77-archive.tar.xz",
+            "sha256": "981339cc86d7b8779e9a3c17e72d8c5e1a8a2d06c24db692eecabed8e746a3c7",
+            "md5": "d4b265d626d59f852a41a73b1fea9dc9",
+            "size": "81729748"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcurand/linux-sbsa/libcurand-linux-sbsa-10.3.7.77-archive.tar.xz",
+            "sha256": "a189b8456e86a5f53c73f7fd392bf158d81d72a4e94f6853d2056cd67454e858",
+            "md5": "3f815e6953516eaa3f51b47fea151537",
+            "size": "81711072"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcurand/windows-x86_64/libcurand-windows-x86_64-10.3.7.77-archive.zip",
+            "sha256": "f4554a9bbc933118ff7cde51db2664e17b23ffb5d32715157bee4564bba8bfd7",
+            "md5": "245d5b349e7b7a5deea05e032a7d62ac",
+            "size": "55075353"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcurand/linux-aarch64/libcurand-linux-aarch64-10.3.7.77-archive.tar.xz",
+            "sha256": "eab273ca1d30659f026600d15cd0492d511408ae2141349cdf2edadd3da2661d",
+            "md5": "8739d2194ad5d16db1b90d9210dd51cc",
+            "size": "83949508"
+        }
+    },
+    "libcusolver": {
+        "name": "CUDA cuSOLVER",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusolver/LICENSE.txt",
+        "version": "11.7.1.2",
+        "linux-x86_64": {
+            "relative_path": "libcusolver/linux-x86_64/libcusolver-linux-x86_64-11.7.1.2-archive.tar.xz",
+            "sha256": "7cf794bf21c4947d0922e378984fa7939f0811bfc355121be1a0d44cd8695c09",
+            "md5": "0de2d9376f0ada4792dc931a1313ff60",
+            "size": "159512244"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusolver/linux-sbsa/libcusolver-linux-sbsa-11.7.1.2-archive.tar.xz",
+            "sha256": "96bdff422ac078049e70442404a5f4027c64d58881efdfd47eb32d3bcfdd3b44",
+            "md5": "f055a72d4f87ecd4c624110713bd286f",
+            "size": "158302060"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusolver/windows-x86_64/libcusolver-windows-x86_64-11.7.1.2-archive.zip",
+            "sha256": "9999cbbf5d3789bb766ed3336dfb8d9be02832ffc5f36b1c37b9aa099ab47604",
+            "md5": "14cccf5792c2f8ea6dc5a6accb421d3c",
+            "size": "147388290"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcusolver/linux-aarch64/libcusolver-linux-aarch64-11.7.1.2-archive.tar.xz",
+            "sha256": "d7e578143ebd90582873cb4c84f0f29ae1b3f086104a7660f5a63a28a115b9e6",
+            "md5": "9aed9bb2e94efb2aa03c8db542003adb",
+            "size": "174581012"
+        }
+    },
+    "libcusparse": {
+        "name": "CUDA cuSPARSE",
+        "license": "CUDA Toolkit",
+        "license_path": "libcusparse/LICENSE.txt",
+        "version": "12.5.4.2",
+        "linux-x86_64": {
+            "relative_path": "libcusparse/linux-x86_64/libcusparse-linux-x86_64-12.5.4.2-archive.tar.xz",
+            "sha256": "a9ad797756a7bb9a92bf8a63768dec837af38064ee8be3c32e21382e03604bd8",
+            "md5": "e7e5312dbf7d472fec153dfead67c876",
+            "size": "236134716"
+        },
+        "linux-sbsa": {
+            "relative_path": "libcusparse/linux-sbsa/libcusparse-linux-sbsa-12.5.4.2-archive.tar.xz",
+            "sha256": "27f5743ca677a8b0144a824f95f6674f39f3effdac50fdd15e050a9a87069d8b",
+            "md5": "ef319172b2adaace463a08db5a63e209",
+            "size": "235710908"
+        },
+        "windows-x86_64": {
+            "relative_path": "libcusparse/windows-x86_64/libcusparse-windows-x86_64-12.5.4.2-archive.zip",
+            "sha256": "ab409eee74ab63d5f2e78473d5901c0ce4d414161a1b30838d4e0dc857b2452f",
+            "md5": "2978fdfe0029c439441ae6e574fc1edf",
+            "size": "211361778"
+        },
+        "linux-aarch64": {
+            "relative_path": "libcusparse/linux-aarch64/libcusparse-linux-aarch64-12.5.4.2-archive.tar.xz",
+            "sha256": "fc790c3d0d194fc96212bde94c8a22016e63a07d048ac6e9e49fdc8cf2a2dfcc",
+            "md5": "4ab706313af2f1a77f0ee89796fe0f3e",
+            "size": "253390908"
+        }
+    },
+    "libnpp": {
+        "name": "CUDA NPP",
+        "license": "CUDA Toolkit",
+        "license_path": "libnpp/LICENSE.txt",
+        "version": "12.3.1.54",
+        "linux-x86_64": {
+            "relative_path": "libnpp/linux-x86_64/libnpp-linux-x86_64-12.3.1.54-archive.tar.xz",
+            "sha256": "0a7f5bb81e65e60775f831990a567394682a209694b396a4e9233a6c91db65e3",
+            "md5": "f1a61e38a71c751a7c904a66362ccfea",
+            "size": "182688996"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnpp/linux-sbsa/libnpp-linux-sbsa-12.3.1.54-archive.tar.xz",
+            "sha256": "0901bdf3abc7c3d4143acebb058ba5f95c1dfd092f25ce0c52d6b6974585a564",
+            "md5": "3fbbf44ca4a36f6040ffe3b77fa82534",
+            "size": "182191412"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnpp/windows-x86_64/libnpp-windows-x86_64-12.3.1.54-archive.zip",
+            "sha256": "9a5271ce10478945eaa730360226e0c6f408425bb5689d5cf48bb4ca8085a008",
+            "md5": "4c9546d1e16b00cd400871dcfc17a537",
+            "size": "154933759"
+        },
+        "linux-aarch64": {
+            "relative_path": "libnpp/linux-aarch64/libnpp-linux-aarch64-12.3.1.54-archive.tar.xz",
+            "sha256": "eb0473643b991be77b64b31f5e63437203e1167bbc9274d7f6a6ad5114d048fd",
+            "md5": "40c771b024287b7509ada380aad87a15",
+            "size": "200333628"
+        }
+    },
+    "libnvfatbin": {
+        "name": "NVIDIA compiler library for fatbin interaction",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvfatbin/LICENSE.txt",
+        "version": "12.6.77",
+        "linux-x86_64": {
+            "relative_path": "libnvfatbin/linux-x86_64/libnvfatbin-linux-x86_64-12.6.77-archive.tar.xz",
+            "sha256": "a4046f5337656af57bb3861dd80207143dc928c3ff9a12670fb982f1e3e17ee5",
+            "md5": "b0385eef134ed932f3295ed9e13e9839",
+            "size": "909740"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvfatbin/linux-sbsa/libnvfatbin-linux-sbsa-12.6.77-archive.tar.xz",
+            "sha256": "0311c19b6e08b173d915fccfe70a9250b7cac4e456878a0e3bedfc81d878cf2f",
+            "md5": "0fa0ed520efcb7e4228b7f91b2f8fe0a",
+            "size": "818636"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvfatbin/windows-x86_64/libnvfatbin-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "d54d37d51301f3d478e0f148e1755ab357905876d75e675aa3168c815bf2ed1d",
+            "md5": "d421dfd34e0d2f70613fc9c6b4b66e87",
+            "size": "2181182"
+        },
+        "linux-aarch64": {
+            "relative_path": "libnvfatbin/linux-aarch64/libnvfatbin-linux-aarch64-12.6.77-archive.tar.xz",
+            "sha256": "4d6c69acf31fee099d6065cb4c6fee2fe9bff9299c55e0a957c567377d1c2d64",
+            "md5": "7bd654173af88b4dd0acc38eb21d5929",
+            "size": "792100"
+        }
+    },
+    "libnvidia_nscq": {
+        "name": "NVIDIA NSCQ API",
+        "license": "NVIDIA Driver",
+        "license_path": "libnvidia_nscq/LICENSE.txt",
+        "version": "560.35.05",
+        "linux-x86_64": {
+            "relative_path": "libnvidia_nscq/linux-x86_64/libnvidia_nscq-linux-x86_64-560.35.05-archive.tar.xz",
+            "sha256": "5458c10c0d9d2236ff59aad1229eaf6532e33606225b295c339d5fe6dbcdf63d",
+            "md5": "ee7735500ff7f89d5a4045cc74e69c86",
+            "size": "356512"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvidia_nscq/linux-sbsa/libnvidia_nscq-linux-sbsa-560.35.05-archive.tar.xz",
+            "sha256": "6b567fdf2ece0ea4d1a23cfad35f2ec32a4778276e8025c4cf6c84cab703e36a",
+            "md5": "82f61331e0b8dfbef3f5ff9f783e91a3",
+            "size": "351164"
+        }
+    },
+    "libnvjitlink": {
+        "name": "NVIDIA compiler library for JIT LTO functionality",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjitlink/LICENSE.txt",
+        "version": "12.6.85",
+        "linux-x86_64": {
+            "relative_path": "libnvjitlink/linux-x86_64/libnvjitlink-linux-x86_64-12.6.85-archive.tar.xz",
+            "sha256": "1055077ce594fad6fd86d23604c60c64b673cdc8dd01fae7e0cbec633c35930d",
+            "md5": "d18300ed688cf96a1828dee9126c5b3c",
+            "size": "28960912"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjitlink/linux-sbsa/libnvjitlink-linux-sbsa-12.6.85-archive.tar.xz",
+            "sha256": "05e5ddcadc46f17e18e22b9b782e6c19f0d8c8e8bd13c37c51d7f8288fa9810e",
+            "md5": "e3ecdefeb7568ecdb7214f7dd746613b",
+            "size": "26727900"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjitlink/windows-x86_64/libnvjitlink-windows-x86_64-12.6.85-archive.zip",
+            "sha256": "035445b0be5f7cf4b7ee26f0a476de9d25322857b728df270bb11f3e61d0623f",
+            "md5": "122bc2d883ddb1523e6f9407e76d2e5e",
+            "size": "153235665"
+        },
+        "linux-aarch64": {
+            "relative_path": "libnvjitlink/linux-aarch64/libnvjitlink-linux-aarch64-12.6.85-archive.tar.xz",
+            "sha256": "65497b5bf4abd81fa993bf89996e7e9678a801284d8df798ddceb00502972ed6",
+            "md5": "d3de43c454927535f637866a07c1eec7",
+            "size": "27881168"
+        }
+    },
+    "libnvjpeg": {
+        "name": "CUDA nvJPEG",
+        "license": "CUDA Toolkit",
+        "license_path": "libnvjpeg/LICENSE.txt",
+        "version": "12.3.3.54",
+        "linux-x86_64": {
+            "relative_path": "libnvjpeg/linux-x86_64/libnvjpeg-linux-x86_64-12.3.3.54-archive.tar.xz",
+            "sha256": "f74f6aee35ef4fb1619bc2a67be943c3d1a84d6746b41788c44a7d3b0d9ae3b4",
+            "md5": "e21f0dc4f94bc875ef99e1afbfd85bbe",
+            "size": "2579560"
+        },
+        "linux-sbsa": {
+            "relative_path": "libnvjpeg/linux-sbsa/libnvjpeg-linux-sbsa-12.3.3.54-archive.tar.xz",
+            "sha256": "6970db1c9757f3ae30adba21d7c1306fd5afc4cb034b0739c711691a481d3ed4",
+            "md5": "01811faaa7d3de0353169948247aeb02",
+            "size": "2418632"
+        },
+        "windows-x86_64": {
+            "relative_path": "libnvjpeg/windows-x86_64/libnvjpeg-windows-x86_64-12.3.3.54-archive.zip",
+            "sha256": "15c1b28e623598eb75f48d02bfd34efa83b35e3f8d1d5241c93a385d0bea9d18",
+            "md5": "63f0c5626a07b2850e6eadb704685d69",
+            "size": "2829340"
+        },
+        "linux-aarch64": {
+            "relative_path": "libnvjpeg/linux-aarch64/libnvjpeg-linux-aarch64-12.3.3.54-archive.tar.xz",
+            "sha256": "e81f56682cb4d6e837d5527aaf1acd26ab8eace470b5e7a32f9a8d685e7ef2bc",
+            "md5": "6e90b73e124be49f09b9fe517dff5bb6",
+            "size": "2562184"
+        }
+    },
+    "libnvsdm": {
+        "name": "LIBNVSDM",
+        "license": "NVIDIA",
+        "license_path": "libnvsdm/LICENSE.txt",
+        "version": "560.35.05",
+        "linux-x86_64": {
+            "relative_path": "libnvsdm/linux-x86_64/libnvsdm-linux-x86_64-560.35.05-archive.tar.xz",
+            "sha256": "e122bd02de900b86f86b4725f713e8a040dae4f5f07e4b4fb6de7a7a1adcb088",
+            "md5": "85eebfb90260150f28a9e643a3c1ae61",
+            "size": "549728"
+        }
+    },
+    "nsight_compute": {
+        "name": "Nsight Compute",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_compute/LICENSE.txt",
+        "version": "2024.3.2.3",
+        "linux-x86_64": {
+            "relative_path": "nsight_compute/linux-x86_64/nsight_compute-linux-x86_64-2024.3.2.3-archive.tar.xz",
+            "sha256": "c37b4e45582a5eef39f5f3b4aee89e8805eac5ce236c960d7a42b97106ceb4d9",
+            "md5": "a14bdec76126b4a642aa636eca3e3f76",
+            "size": "429295908"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_compute/linux-sbsa/nsight_compute-linux-sbsa-2024.3.2.3-archive.tar.xz",
+            "sha256": "213e080e2b7ccbbc11ae55dffd316cf24d6e46811b23a2b3596190b4cd12f919",
+            "md5": "9c9abcc88a967d7fab4e9503bf6953b0",
+            "size": "218632392"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_compute/windows-x86_64/nsight_compute-windows-x86_64-2024.3.2.3-archive.zip",
+            "sha256": "7a7d8b33aa928f5e1fe130e239ca869ff019e4e0e2103d6f0b8bbdecfa642987",
+            "md5": "2500473f4975306dd0f7ee06ab8e49b4",
+            "size": "462207543"
+        },
+        "linux-aarch64": {
+            "relative_path": "nsight_compute/linux-aarch64/nsight_compute-linux-aarch64-2024.3.2.3-archive.tar.xz",
+            "sha256": "ae5d005c398a97f410b57ddc9eb12b5bf74502e861678b9067959bf2d98cfcff",
+            "md5": "94c85a947f3f8c00b95c34766297ae9c",
+            "size": "429331864"
+        }
+    },
+    "nsight_systems": {
+        "name": "Nsight Systems",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_systems/LICENSE.txt",
+        "version": "2024.5.1.113",
+        "linux-x86_64": {
+            "relative_path": "nsight_systems/linux-x86_64/nsight_systems-linux-x86_64-2024.5.1.113-archive.tar.xz",
+            "sha256": "b34b829866bcd2c38432ea9c3f4f2feaca52dead50391e3f3bcce654fafdcc2b",
+            "md5": "3579478a0393dbfdc4d0b854f4a55212",
+            "size": "254397476"
+        },
+        "linux-sbsa": {
+            "relative_path": "nsight_systems/linux-sbsa/nsight_systems-linux-sbsa-2024.5.1.113-archive.tar.xz",
+            "sha256": "c19dc46fc7846abd8dfb4058bb9877232937238682c5d212f61adb39ca2eaadc",
+            "md5": "a800f94276f04817cdce5c7fbeafa61a",
+            "size": "215840944"
+        },
+        "windows-x86_64": {
+            "relative_path": "nsight_systems/windows-x86_64/nsight_systems-windows-x86_64-2024.5.1.113-archive.zip",
+            "sha256": "5bc27dba701c9dadc0659f7a471866d6d7af717db0c741bba87fb9ec18bd130e",
+            "md5": "ab5730ccd853fbfe0bca3ab0d3cbed52",
+            "size": "350421706"
+        }
+    },
+    "nsight_vse": {
+        "name": "Nsight Visual Studio Edition (VSE)",
+        "license": "NVIDIA SLA",
+        "license_path": "nsight_vse/LICENSE.txt",
+        "version": "2024.3.0.24164",
+        "windows-x86_64": {
+            "relative_path": "nsight_vse/windows-x86_64/nsight_vse-windows-x86_64-2024.3.0.24164-archive.zip",
+            "sha256": "f06b1b9d9e4bcdf6cb44a85c506ecbf55482c4557df02c1906c1d469986b371a",
+            "md5": "e86b066ca8aa0922c2db274757e40dad",
+            "size": "471792358"
+        }
+    },
+    "nvidia_driver": {
+        "name": "NVIDIA Linux Driver",
+        "license": "NVIDIA Driver",
+        "license_path": "nvidia_driver/LICENSE.txt",
+        "version": "560.35.05",
+        "linux-x86_64": {
+            "relative_path": "nvidia_driver/linux-x86_64/nvidia_driver-linux-x86_64-560.35.05-archive.tar.xz",
+            "sha256": "665d0189535e06f79e5791d1971e6892492593964d4013cb6497461254cebdfe",
+            "md5": "19b49dd51599aab329e5ba3958f3965e",
+            "size": "375248208"
+        },
+        "linux-sbsa": {
+            "relative_path": "nvidia_driver/linux-sbsa/nvidia_driver-linux-sbsa-560.35.05-archive.tar.xz",
+            "sha256": "766b61e7a006015867a7bf62a802c585e30eb54d70f2e5b10902866c12550da9",
+            "md5": "149d3a974cccdc95e2d7d811218f47c5",
+            "size": "287682956"
+        }
+    },
+    "nvidia_fs": {
+        "name": "NVIDIA filesystem",
+        "license": "CUDA Toolkit",
+        "license_path": "nvidia_fs/LICENSE.txt",
+        "version": "2.22.3",
+        "linux-x86_64": {
+            "relative_path": "nvidia_fs/linux-x86_64/nvidia_fs-linux-x86_64-2.22.3-archive.tar.xz",
+            "sha256": "67ac2e05a6388db2824c454e0bdd808d662aa1fe63ad3292471b144fb0c7fad1",
+            "md5": "605ff67650a8ae1f72a9bd8540ed0ee0",
+            "size": "59284"
+        },
+        "linux-sbsa": {
+            "relative_path": "nvidia_fs/linux-sbsa/nvidia_fs-linux-sbsa-2.22.3-archive.tar.xz",
+            "sha256": "1c73cfb016ce4c6b0c99d46084a678a5e062875e1180b556bda624f7648653f6",
+            "md5": "8debe062baaa33cd4283237d112633c4",
+            "size": "59284"
+        },
+        "linux-aarch64": {
+            "relative_path": "nvidia_fs/linux-aarch64/nvidia_fs-linux-aarch64-2.22.3-archive.tar.xz",
+            "sha256": "7d8db9cf65b6c29198a6c29749ffb5aea3367c1adee71c6bd10169fcaca488db",
+            "md5": "076dbd175b9dbacd9a199f29069161e5",
+            "size": "59288"
+        }
+    },
+    "visual_studio_integration": {
+        "name": "CUDA Visual Studio Integration",
+        "license": "CUDA Toolkit",
+        "license_path": "visual_studio_integration/LICENSE.txt",
+        "version": "12.6.77",
+        "windows-x86_64": {
+            "relative_path": "visual_studio_integration/windows-x86_64/visual_studio_integration-windows-x86_64-12.6.77-archive.zip",
+            "sha256": "79345a5f54a2dcd72b8324586a22a3545d948567fa3fd144038a6261866818a3",
+            "md5": "f59a994431512c0040cd381a66287086",
+            "size": "533182"
+        }
+    }
+}
diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
index 32c0cff09913..9f3b818fdba7 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/releases.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
@@ -101,9 +101,9 @@
   };
 
   "12.6" = {
-    version = "12.6.0";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.6.0/local_installers/cuda_12.6.0_560.28.03_linux.run";
-    sha256 = "sha256-MasEOU5psU3YZW4rRMKHfbGg6Jjf+KdUakxihDgQG5Q=";
+    version = "12.6.3";
+    url = "https://developer.download.nvidia.com/compute/cuda/12.6.3/local_installers/cuda_12.6.3_560.35.05_linux.run";
+    sha256 = "sha256-gdYOSARHlteIOqigSa/mUBuEPyxFY5s3A7I3jeMNVdM=";
   };
 
   "12.8" = {
