From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enable{Mpi,Python,Fortran} vs {mpi,python,Fortran}Support
Date: Mon, 09 Jun 2025 06:57:30 +0000
Message-ID: <415208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415208
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by running `rg $keyword | wc -l` in nixpkgs i got:
| Feature | Enable | Support |
|---------|--------|---------|
| mpi     | 37     | 101     |
| python  | 245    | 271     |
| fortran | 10     | 34      |
| openmp  | 20     | 0       |
| perl    | 6      | 31      |

I would prefer to use united flags in nixpkgs to facility scope override like 
```nix
  petscPackages = lib.makeScope newScope (self: {
    inherit
      mpi
      python3
      python3Packages
      # global override options
      mpiSupport
      fortranSupport
      pythonSupport
      precision
      ;
    enableMpi = self.mpiSupport;

    petscPackages = self;
    # external libraries
    blas = self.callPackage blas.override { };
    lapack = self.callPackage lapack.override { };
    hdf5 = self.callPackage hdf5.override {
      fortran = gfortran;
      cppSupport = !mpiSupport;
    };
    metis = self.callPackage metis.override { };
    parmetis = self.callPackage parmetis.override { };
    scotch = self.callPackage scotch.override { };
    scalapack = self.callPackage scalapack.override { };
    mumps = self.callPackage mumps.override { };
    p4est = self.callPackage p4est.override { };
    hypre = self.callPackage hypre.override { };
    fftw = self.callPackage fftw.override { };
    superlu = self.callPackage superlu.override { };
    superlu_dist = self.callPackage superlu_dist.override { };
    suitesparse = self.callPackage suitesparse.override { };
  });
```

If we can change all enable* flag to *support flag or vice versa. Then we can have a united feature flags across packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415208
